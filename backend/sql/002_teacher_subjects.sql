CREATE TABLE IF NOT EXISTS teacher_subjects (
    id TEXT PRIMARY KEY,
    school_id TEXT NOT NULL REFERENCES schools(id) ON DELETE RESTRICT,
    teacher_id TEXT NOT NULL,
    subject_id TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    UNIQUE (teacher_id, subject_id),

    FOREIGN KEY (teacher_id, school_id)
        REFERENCES teachers(id, school_id) ON DELETE CASCADE,

    FOREIGN KEY (subject_id, school_id)
        REFERENCES subjects(id, school_id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_teacher_subjects_teacher
    ON teacher_subjects(school_id, teacher_id);

CREATE INDEX IF NOT EXISTS idx_teacher_subjects_subject
    ON teacher_subjects(school_id, subject_id);