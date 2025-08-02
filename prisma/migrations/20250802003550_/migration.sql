-- CreateEnum
CREATE TYPE "public"."rol_usuario" AS ENUM ('CLIENTE', 'VETERINARIO', 'ADMIN');

-- CreateEnum
CREATE TYPE "public"."estado_cita" AS ENUM ('PENDIENTE', 'CONFIRMADA', 'CANCELADA', 'ATENDIDA', 'NO_ATENDIDA');

-- CreateEnum
CREATE TYPE "public"."estado_pago" AS ENUM ('PENDIENTE', 'VALIDADO', 'RECHAZADO');

-- CreateEnum
CREATE TYPE "public"."banco_enum" AS ENUM ('BCP', 'YAPE', 'PLIN', 'BBVA', 'INTERBANK');

-- CreateTable
CREATE TABLE "public"."usuarios" (
    "id" UUID NOT NULL,
    "nombres" VARCHAR(100) NOT NULL,
    "apellidos" VARCHAR(100) NOT NULL,
    "correo" VARCHAR(150) NOT NULL,
    "telefono" VARCHAR(20) NOT NULL,
    "username" VARCHAR(50) NOT NULL,
    "password" VARCHAR(255) NOT NULL,
    "rol" "public"."rol_usuario" NOT NULL,
    "creado_en" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "actualizado_en" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "usuarios_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."especies" (
    "id" UUID NOT NULL,
    "nombre" VARCHAR(100) NOT NULL,

    CONSTRAINT "especies_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."razas" (
    "id" UUID NOT NULL,
    "nombre" VARCHAR(100) NOT NULL,
    "especie_id" UUID NOT NULL,

    CONSTRAINT "razas_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."mascotas" (
    "id" UUID NOT NULL,
    "nombre" VARCHAR(100) NOT NULL,
    "fecha_nacimiento" TIMESTAMP(3),
    "especie_id" UUID,
    "raza_id" UUID,
    "usuario_id" UUID NOT NULL,
    "creado_en" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "mascotas_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."veterinarios" (
    "id" UUID NOT NULL,
    "usuario_id" UUID NOT NULL,
    "especialidad" VARCHAR(100),

    CONSTRAINT "veterinarios_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."citas" (
    "id" UUID NOT NULL,
    "mascota_id" UUID NOT NULL,
    "veterinario_id" UUID,
    "fecha" DATE NOT NULL,
    "hora" TIME NOT NULL,
    "estado" "public"."estado_cita" NOT NULL DEFAULT 'PENDIENTE',
    "creado_en" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "actualizado_en" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "citas_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."pagos" (
    "id" UUID NOT NULL,
    "cita_id" UUID NOT NULL,
    "imagen_voucher" TEXT NOT NULL,
    "banco" "public"."banco_enum" NOT NULL,
    "estado" "public"."estado_pago" NOT NULL DEFAULT 'PENDIENTE',
    "creado_en" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "actualizado_en" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "pagos_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."observaciones_clinicas" (
    "id" UUID NOT NULL,
    "cita_id" UUID NOT NULL,
    "veterinario_id" UUID,
    "descripcion" TEXT NOT NULL,
    "creado_en" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "observaciones_clinicas_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."notificaciones" (
    "id" UUID NOT NULL,
    "usuario_id" UUID NOT NULL,
    "mensaje" TEXT NOT NULL,
    "leido" BOOLEAN NOT NULL DEFAULT false,
    "creado_en" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "notificaciones_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."configuracion_sistema" (
    "id" UUID NOT NULL,
    "campo" VARCHAR(100) NOT NULL,
    "valor" TEXT NOT NULL,

    CONSTRAINT "configuracion_sistema_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "usuarios_correo_key" ON "public"."usuarios"("correo");

-- CreateIndex
CREATE UNIQUE INDEX "usuarios_telefono_key" ON "public"."usuarios"("telefono");

-- CreateIndex
CREATE UNIQUE INDEX "usuarios_username_key" ON "public"."usuarios"("username");

-- CreateIndex
CREATE UNIQUE INDEX "especies_nombre_key" ON "public"."especies"("nombre");

-- CreateIndex
CREATE UNIQUE INDEX "razas_nombre_especie_id_key" ON "public"."razas"("nombre", "especie_id");

-- CreateIndex
CREATE UNIQUE INDEX "veterinarios_usuario_id_key" ON "public"."veterinarios"("usuario_id");

-- CreateIndex
CREATE UNIQUE INDEX "pagos_cita_id_key" ON "public"."pagos"("cita_id");

-- CreateIndex
CREATE UNIQUE INDEX "observaciones_clinicas_cita_id_key" ON "public"."observaciones_clinicas"("cita_id");

-- CreateIndex
CREATE UNIQUE INDEX "configuracion_sistema_campo_key" ON "public"."configuracion_sistema"("campo");

-- AddForeignKey
ALTER TABLE "public"."razas" ADD CONSTRAINT "razas_especie_id_fkey" FOREIGN KEY ("especie_id") REFERENCES "public"."especies"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."mascotas" ADD CONSTRAINT "mascotas_especie_id_fkey" FOREIGN KEY ("especie_id") REFERENCES "public"."especies"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."mascotas" ADD CONSTRAINT "mascotas_raza_id_fkey" FOREIGN KEY ("raza_id") REFERENCES "public"."razas"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."mascotas" ADD CONSTRAINT "mascotas_usuario_id_fkey" FOREIGN KEY ("usuario_id") REFERENCES "public"."usuarios"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."veterinarios" ADD CONSTRAINT "veterinarios_usuario_id_fkey" FOREIGN KEY ("usuario_id") REFERENCES "public"."usuarios"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."citas" ADD CONSTRAINT "citas_mascota_id_fkey" FOREIGN KEY ("mascota_id") REFERENCES "public"."mascotas"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."citas" ADD CONSTRAINT "citas_veterinario_id_fkey" FOREIGN KEY ("veterinario_id") REFERENCES "public"."usuarios"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."pagos" ADD CONSTRAINT "pagos_cita_id_fkey" FOREIGN KEY ("cita_id") REFERENCES "public"."citas"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."observaciones_clinicas" ADD CONSTRAINT "observaciones_clinicas_cita_id_fkey" FOREIGN KEY ("cita_id") REFERENCES "public"."citas"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."observaciones_clinicas" ADD CONSTRAINT "observaciones_clinicas_veterinario_id_fkey" FOREIGN KEY ("veterinario_id") REFERENCES "public"."usuarios"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."notificaciones" ADD CONSTRAINT "notificaciones_usuario_id_fkey" FOREIGN KEY ("usuario_id") REFERENCES "public"."usuarios"("id") ON DELETE CASCADE ON UPDATE CASCADE;
