
-- PROYECTO: MISION ESPACIAL 8
-- VERSION: 0.1.0
-- FECHA: 26/11/2026
--
-- Referencia de la estructura de Supabase.
-- NO ejecutar nuevamente sobre la base de datos existente.
-- No contiene datos familiares ni credenciales privadas.
-- Para una instalacion nueva se deben autorizar los usuarios
-- manualmente antes de utilizar la aplicacion.

BEGIN;

CREATE TABLE public.mission_members (
    user_id uuid PRIMARY KEY REFERENCES auth.users(id)
);

ALTER TABLE public.mission_members
ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Read own membership"
ON public.mission_members
FOR SELECT TO authenticated
USING (user_id = auth.uid());

CREATE TABLE public.mission_checks (
    item_id text PRIMARY KEY,
    completed boolean NOT NULL DEFAULT false,
    updated_at timestamptz NOT NULL DEFAULT now(),
    updated_by uuid DEFAULT auth.uid()
);

CREATE TABLE public.mission_expenses (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    concept text NOT NULL,
    amount numeric(12,2) NOT NULL CHECK (amount > 0),
    created_at timestamptz DEFAULT now(),
    created_by uuid DEFAULT auth.uid()
);

CREATE TABLE public.mission_notes (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    content text NOT NULL,
    created_at timestamptz DEFAULT now(),
    created_by uuid DEFAULT auth.uid()
);

CREATE TABLE public.mission_config (
    id text PRIMARY KEY,
    data jsonb NOT NULL DEFAULT '{}'::jsonb
);

DO $$
DECLARE
    t text;
BEGIN
    FOREACH t IN ARRAY ARRAY[
        'mission_checks',
        'mission_expenses',
        'mission_notes',
        'mission_config'
    ]
    LOOP
        EXECUTE format(
            'ALTER TABLE public.%I ENABLE ROW LEVEL SECURITY', t
        );

        EXECUTE format(
            'CREATE POLICY family_access ON public.%I
             FOR ALL TO authenticated
             USING (EXISTS (
                SELECT 1 FROM public.mission_members
                WHERE user_id = auth.uid()
             ))
             WITH CHECK (EXISTS (
                SELECT 1 FROM public.mission_members
                WHERE user_id = auth.uid()
             ))', t
        );

        EXECUTE format(
            'REVOKE ALL ON public.%I FROM anon', t
        );

        EXECUTE format(
            'GRANT SELECT, INSERT, UPDATE, DELETE
             ON public.%I TO authenticated', t
        );

        EXECUTE format(
            'ALTER TABLE public.%I REPLICA IDENTITY FULL', t
        );

        EXECUTE format(
            'ALTER PUBLICATION supabase_realtime
             ADD TABLE public.%I', t
        );
    END LOOP;
END $$;

REVOKE ALL ON public.mission_members
FROM anon, authenticated;

GRANT SELECT ON public.mission_members
TO authenticated;

COMMIT;

-- CONFIGURACION DE LA APLICACION
--
-- mission_config contiene un registro con id = 'main'.
--
-- Estructura JSON:
-- title: titulo de la mision.
-- subtitle: subtitulo.
-- destination: destino.
-- birthday: fecha y hora de la celebracion.
-- sat: actividades del sabado.
-- sun: actividades del domingo.
-- food: restaurantes por descubrir.
-- familiar: restaurantes conocidos.
--
-- Formato de actividades:
-- [hora, descripcion, icono]
--
-- Formato de restaurantes por descubrir:
-- [nombre, comida, hora de cierre, icono]
--
-- Formato de restaurantes conocidos:
-- [nombre, icono]
--
-- IDENTIFICADORES DE CHECKS
--
-- sat0, sat1... Actividades del sabado.
-- sun0, sun1... Actividades del domingo.
-- food0, food1... Restaurantes por descubrir.
-- fav0, fav1... Restaurantes conocidos.
--
-- ADVERTENCIA:
-- No cambiar el orden de las actividades sin migrar
-- los identificadores de checks correspondientes.
--
-- SEGURIDAD
--
-- Solo los miembros autorizados deben acceder a los datos.
-- Mantener RLS habilitado.
-- Desactivar registros publicos.
-- Nunca publicar secret keys ni contrasenas.
--
-- ESTADO
--
-- Creacion de tablas: ejecutada correctamente.
-- Carga del itinerario: ejecutada correctamente.
-- Pruebas de seguridad: pendientes.
-- Pruebas de sincronizacion: pendientes.
-- Funcionamiento sin conexion: pendiente.
--
-- REGLA DE CONTINUIDAD
--
-- Actualizar este documento despues de cualquier
-- modificacion de la estructura de Supabase.
-- No eliminar ni reiniciar tablas existentes sin
-- autorizacion y respaldo previo.
