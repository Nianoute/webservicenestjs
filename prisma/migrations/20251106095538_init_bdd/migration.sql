-- CreateEnum
CREATE TYPE "Role" AS ENUM ('ADMIN', 'UTILISATEUR');

-- CreateTable
CREATE TABLE "Utilisateur" (
    "utilisateurId" SERIAL NOT NULL,
    "email" TEXT NOT NULL,
    "nomPrenom" TEXT,
    "pseudo" TEXT NOT NULL,
    "motDePasse" TEXT NOT NULL,
    "role" "Role" NOT NULL DEFAULT 'UTILISATEUR',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Utilisateur_pkey" PRIMARY KEY ("utilisateurId")
);

-- CreateTable
CREATE TABLE "Poste" (
    "posteId" SERIAL NOT NULL,
    "titre" TEXT NOT NULL,
    "contenu" TEXT NOT NULL,
    "idUtilisateur" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Poste_pkey" PRIMARY KEY ("posteId")
);

-- CreateTable
CREATE TABLE "Like" (
    "id" SERIAL NOT NULL,
    "idPoste" INTEGER NOT NULL,
    "idUtilisateur" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "deletedAt" TIMESTAMP(3),

    CONSTRAINT "Like_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Utilisateur_email_key" ON "Utilisateur"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Utilisateur_pseudo_key" ON "Utilisateur"("pseudo");

-- CreateIndex
CREATE INDEX "Poste_createdAt_idx" ON "Poste"("createdAt");

-- CreateIndex
CREATE INDEX "Poste_idUtilisateur_idx" ON "Poste"("idUtilisateur");

-- CreateIndex
CREATE UNIQUE INDEX "Like_idPoste_idUtilisateur_key" ON "Like"("idPoste", "idUtilisateur");

-- AddForeignKey
ALTER TABLE "Poste" ADD CONSTRAINT "Poste_idUtilisateur_fkey" FOREIGN KEY ("idUtilisateur") REFERENCES "Utilisateur"("utilisateurId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Like" ADD CONSTRAINT "Like_idPoste_fkey" FOREIGN KEY ("idPoste") REFERENCES "Poste"("posteId") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Like" ADD CONSTRAINT "Like_idUtilisateur_fkey" FOREIGN KEY ("idUtilisateur") REFERENCES "Utilisateur"("utilisateurId") ON DELETE CASCADE ON UPDATE CASCADE;
