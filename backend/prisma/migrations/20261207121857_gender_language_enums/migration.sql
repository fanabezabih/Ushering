-- 1. Drop the old tables first (the table "Language" blocks the enum of the same name)
DROP TABLE "ApplicantLanguage";
DROP TABLE "Language";

-- 2. Create the new enums
CREATE TYPE "Gender" AS ENUM ('MALE', 'FEMALE');

CREATE TYPE "Language" AS ENUM (
  'AMHARIC', 'OROMO', 'TIGRINYA', 'SOMALI', 'AFAR', 'SIDAMA',
  'WOLAYTTA', 'GURAGE', 'HADIYYA', 'GAMO', 'GEDEO', 'KAFFA',
  'SILTE', 'KAMBAATA', 'AGEW', 'HARARI', 'ARABIC', 'ENGLISH', 'OTHER'
);

-- 3. Convert gender from text to enum (anything that isn't male/female becomes NULL)
ALTER TABLE "Applicant"
  ALTER COLUMN "gender" TYPE "Gender"
  USING (
    CASE UPPER("gender")
      WHEN 'MALE' THEN 'MALE'::"Gender"
      WHEN 'FEMALE' THEN 'FEMALE'::"Gender"
      ELSE NULL
    END
  );

-- 4. Add the new columns
ALTER TABLE "Applicant"
  ADD COLUMN "languages" "Language"[],
  ADD COLUMN "otherLanguage" TEXT;