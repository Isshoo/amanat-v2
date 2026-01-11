-- CreateEnum
CREATE TYPE "Role" AS ENUM ('SEKRETARIS_KANTOR', 'KETUA_PENGURUS', 'SEKRETARIS_PENGURUS', 'BENDAHARA', 'KEPALA_BAGIAN_PSDM', 'KEPALA_BAGIAN_KEUANGAN', 'KEPALA_BAGIAN_UMUM');

-- CreateEnum
CREATE TYPE "StatusSurat" AS ENUM ('PENGAJUAN', 'DITERIMA', 'DIPROSES', 'DISPOSISI', 'MENUNGGU_PERSETUJUAN', 'MENUNGGU_VERIFIKASI', 'MENUNGGU_TTD', 'MENUNGGU_VALIDASI', 'DISETUJUI', 'SELESAI', 'DIKEMBALIKAN');

-- CreateEnum
CREATE TYPE "StatusDisposisi" AS ENUM ('PENDING', 'DITERUSKAN', 'DITINDAKLANJUTI', 'SELESAI');

-- CreateEnum
CREATE TYPE "SifatSurat" AS ENUM ('INTERNAL', 'EKSTERNAL');

-- CreateTable
CREATE TABLE "User" (
    "id" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "nama" TEXT NOT NULL,
    "role" "Role" NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "kodeBagianId" TEXT,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SuratMasuk" (
    "id" TEXT NOT NULL,
    "nomorSurat" TEXT NOT NULL,
    "tanggalSurat" TIMESTAMP(3) NOT NULL,
    "tanggalDiterima" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "pengirim" TEXT NOT NULL,
    "perihal" TEXT NOT NULL,
    "jenisSurat" "SifatSurat" NOT NULL,
    "status" "StatusSurat" NOT NULL DEFAULT 'DITERIMA',
    "tujuan" TEXT,
    "fileUrl" TEXT,
    "filePublicId" TEXT,
    "keterangan" TEXT,
    "isLengkap" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "createdById" TEXT NOT NULL,

    CONSTRAINT "SuratMasuk_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SuratKeluar" (
    "id" TEXT NOT NULL,
    "nomorSurat" TEXT,
    "nomorSuratAdmin" TEXT,
    "tanggalSurat" TIMESTAMP(3),
    "tujuan" TEXT NOT NULL,
    "perihal" TEXT NOT NULL,
    "jenisSuratId" TEXT,
    "kodeAreaId" TEXT,
    "status" "StatusSurat" NOT NULL DEFAULT 'DIPROSES',
    "isiSurat" TEXT,
    "fileUrl" TEXT,
    "filePublicId" TEXT,
    "finalFileUrl" TEXT,
    "finalFilePublicId" TEXT,
    "isSigned" BOOLEAN NOT NULL DEFAULT false,
    "signedAt" TIMESTAMP(3),
    "keterangan" TEXT,
    "ekspedisi" TEXT,
    "tanggalKirim" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "isRead" BOOLEAN NOT NULL DEFAULT false,
    "createdById" TEXT NOT NULL,
    "suratMasukId" TEXT,

    CONSTRAINT "SuratKeluar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Disposisi" (
    "id" TEXT NOT NULL,
    "instruksi" TEXT NOT NULL,
    "catatan" TEXT,
    "status" "StatusDisposisi" NOT NULL DEFAULT 'PENDING',
    "tanggalDisposisi" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "tanggalSelesai" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "fromUserId" TEXT NOT NULL,
    "toUserId" TEXT NOT NULL,
    "suratMasukId" TEXT,
    "suratKeluarId" TEXT,
    "isRequestLampiran" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "Disposisi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Lampiran" (
    "id" TEXT NOT NULL,
    "fileUrl" TEXT NOT NULL,
    "filePublicId" TEXT NOT NULL,
    "fileName" TEXT NOT NULL,
    "fileType" TEXT NOT NULL,
    "uploadedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "uploadedById" TEXT NOT NULL,
    "suratMasukId" TEXT,
    "suratKeluarId" TEXT,

    CONSTRAINT "Lampiran_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TrackingSurat" (
    "id" TEXT NOT NULL,
    "timestamp" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "aksi" TEXT NOT NULL,
    "keterangan" TEXT,
    "userId" TEXT NOT NULL,
    "suratMasukId" TEXT,
    "suratKeluarId" TEXT,

    CONSTRAINT "TrackingSurat_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "NomorSuratCounter" (
    "id" TEXT NOT NULL,
    "tahun" INTEGER NOT NULL,
    "kodeBagian" TEXT NOT NULL DEFAULT 'SEK',
    "counter" INTEGER NOT NULL DEFAULT 0,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "NomorSuratCounter_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "JenisSurat" (
    "id" TEXT NOT NULL,
    "kode" TEXT NOT NULL,
    "nama" TEXT NOT NULL,
    "format" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "JenisSurat_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "KodeBagian" (
    "id" TEXT NOT NULL,
    "role" TEXT NOT NULL,
    "kodeInternal" TEXT NOT NULL,
    "kodeEksternal" TEXT NOT NULL,
    "namaBagian" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "KodeBagian_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "KodeArea" (
    "id" TEXT NOT NULL,
    "kode" TEXT NOT NULL,
    "nama" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "KodeArea_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE UNIQUE INDEX "SuratKeluar_suratMasukId_key" ON "SuratKeluar"("suratMasukId");

-- CreateIndex
CREATE UNIQUE INDEX "NomorSuratCounter_tahun_kodeBagian_key" ON "NomorSuratCounter"("tahun", "kodeBagian");

-- CreateIndex
CREATE UNIQUE INDEX "JenisSurat_kode_key" ON "JenisSurat"("kode");

-- CreateIndex
CREATE UNIQUE INDEX "KodeBagian_role_key" ON "KodeBagian"("role");

-- CreateIndex
CREATE UNIQUE INDEX "KodeArea_kode_key" ON "KodeArea"("kode");

-- AddForeignKey
ALTER TABLE "User" ADD CONSTRAINT "User_kodeBagianId_fkey" FOREIGN KEY ("kodeBagianId") REFERENCES "KodeBagian"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SuratMasuk" ADD CONSTRAINT "SuratMasuk_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SuratKeluar" ADD CONSTRAINT "SuratKeluar_jenisSuratId_fkey" FOREIGN KEY ("jenisSuratId") REFERENCES "JenisSurat"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SuratKeluar" ADD CONSTRAINT "SuratKeluar_kodeAreaId_fkey" FOREIGN KEY ("kodeAreaId") REFERENCES "KodeArea"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SuratKeluar" ADD CONSTRAINT "SuratKeluar_createdById_fkey" FOREIGN KEY ("createdById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SuratKeluar" ADD CONSTRAINT "SuratKeluar_suratMasukId_fkey" FOREIGN KEY ("suratMasukId") REFERENCES "SuratMasuk"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Disposisi" ADD CONSTRAINT "Disposisi_fromUserId_fkey" FOREIGN KEY ("fromUserId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Disposisi" ADD CONSTRAINT "Disposisi_toUserId_fkey" FOREIGN KEY ("toUserId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Disposisi" ADD CONSTRAINT "Disposisi_suratMasukId_fkey" FOREIGN KEY ("suratMasukId") REFERENCES "SuratMasuk"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Disposisi" ADD CONSTRAINT "Disposisi_suratKeluarId_fkey" FOREIGN KEY ("suratKeluarId") REFERENCES "SuratKeluar"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Lampiran" ADD CONSTRAINT "Lampiran_uploadedById_fkey" FOREIGN KEY ("uploadedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Lampiran" ADD CONSTRAINT "Lampiran_suratMasukId_fkey" FOREIGN KEY ("suratMasukId") REFERENCES "SuratMasuk"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Lampiran" ADD CONSTRAINT "Lampiran_suratKeluarId_fkey" FOREIGN KEY ("suratKeluarId") REFERENCES "SuratKeluar"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TrackingSurat" ADD CONSTRAINT "TrackingSurat_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TrackingSurat" ADD CONSTRAINT "TrackingSurat_suratMasukId_fkey" FOREIGN KEY ("suratMasukId") REFERENCES "SuratMasuk"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TrackingSurat" ADD CONSTRAINT "TrackingSurat_suratKeluarId_fkey" FOREIGN KEY ("suratKeluarId") REFERENCES "SuratKeluar"("id") ON DELETE SET NULL ON UPDATE CASCADE;
