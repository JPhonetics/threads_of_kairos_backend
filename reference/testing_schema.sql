CREATE TABLE "wish_event"(
    "id" UUID NOT NULL,
    "created_on" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "petition_run_id" UUID NOT NULL,
    "wish_id" UUID NOT NULL,
    "event_type" VARCHAR(10) NOT NULL
);
ALTER TABLE
    "wish_event" ADD PRIMARY KEY("id");
COMMENT
ON COLUMN
    "wish_event"."event_type" IS '''pulled'' | ''eliminated''';
CREATE TABLE "petition_run"(
    "id" UUID NOT NULL,
    "created_on" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "mode" VARCHAR(10) NOT NULL,
    "petition_id" UUID NOT NULL,
    "result_wish_id" UUID NULL
);
ALTER TABLE
    "petition_run" ADD PRIMARY KEY("id");
COMMENT
ON COLUMN
    "petition_run"."mode" IS '''fate'' | ''remnant''';
CREATE TABLE "wishes"(
    "id" UUID NOT NULL,
    "created_on" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "modified_on" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "wishes" VARCHAR(255) NOT NULL,
    "petition_id" UUID NOT NULL
);
ALTER TABLE
    "wishes" ADD PRIMARY KEY("id");
CREATE TABLE "petition"(
    "id" UUID NOT NULL,
    "created_on" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "modified_on" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "is_saved" BOOLEAN NOT NULL DEFAULT FALSE,
    "user_id" UUID NULL,
    "guest_token" VARCHAR(255) NULL
);
ALTER TABLE
    "petition" ADD PRIMARY KEY("id");
CREATE TABLE "user"(
    "id" UUID NOT NULL,
    "created_on" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "modified_on" TIMESTAMP(0) WITHOUT TIME ZONE NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "password" VARCHAR(255) NOT NULL
);
ALTER TABLE
    "user" ADD PRIMARY KEY("id");
ALTER TABLE
    "wish_event" ADD CONSTRAINT "wish_event_petition_run_id_foreign" FOREIGN KEY("petition_run_id") REFERENCES "petition_run"("id");
ALTER TABLE
    "wish_event" ADD CONSTRAINT "wish_event_wish_id_foreign" FOREIGN KEY("wish_id") REFERENCES "wishes"("id");
ALTER TABLE
    "wishes" ADD CONSTRAINT "wishes_petition_id_foreign" FOREIGN KEY("petition_id") REFERENCES "petition"("id");
ALTER TABLE
    "petition_run" ADD CONSTRAINT "petition_run_petition_id_foreign" FOREIGN KEY("petition_id") REFERENCES "petition"("id");
ALTER TABLE
    "petition_run" ADD CONSTRAINT "petition_run_result_wish_id_foreign" FOREIGN KEY("result_wish_id") REFERENCES "wishes"("id");
ALTER TABLE
    "petition" ADD CONSTRAINT "petition_user_id_foreign" FOREIGN KEY("user_id") REFERENCES "user"("id");