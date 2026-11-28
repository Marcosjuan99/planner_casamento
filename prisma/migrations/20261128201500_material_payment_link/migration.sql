ALTER TABLE "Payment" ADD COLUMN "materialId" TEXT;

CREATE UNIQUE INDEX "Payment_materialId_key" ON "Payment"("materialId");

ALTER TABLE "Material" ADD COLUMN "paymentCreated" BOOLEAN NOT NULL DEFAULT false;
