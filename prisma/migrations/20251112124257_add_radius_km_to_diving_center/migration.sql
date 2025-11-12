-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_DivingCenter" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "name" TEXT NOT NULL,
    "latitude" REAL NOT NULL,
    "longitude" REAL NOT NULL,
    "radiusKm" REAL NOT NULL DEFAULT 2.5
);
INSERT INTO "new_DivingCenter" ("id", "latitude", "longitude", "name") SELECT "id", "latitude", "longitude", "name" FROM "DivingCenter";
DROP TABLE "DivingCenter";
ALTER TABLE "new_DivingCenter" RENAME TO "DivingCenter";
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;
