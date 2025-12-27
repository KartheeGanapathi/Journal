-- Enable extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS vector;

-- USERS
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255),
    oauth_provider VARCHAR(50),
    oauth_id VARCHAR(255),
    is_active BOOLEAN DEFAULT true,
    preferences JSONB,
    created_at TIMESTAMP DEFAULT now(),
    updated_at TIMESTAMP DEFAULT now()
);

-- DIARY ENTRIES
CREATE TABLE diary_entries (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL,
    audio_url TEXT,
    transcription TEXT,
    raw_text TEXT,
    language VARCHAR(10),
    is_draft BOOLEAN DEFAULT false,
    processing_status VARCHAR(50),
    created_at TIMESTAMP DEFAULT now(),
    updated_at TIMESTAMP DEFAULT now(),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- AI INSIGHTS
CREATE TABLE ai_insights (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    entry_id UUID UNIQUE NOT NULL,
    summary_short TEXT,
    summary_medium TEXT,
    summary_long TEXT,
    sentiment VARCHAR(50),
    sentiment_score DECIMAL(3,2),
    topics JSONB,
    recommendations JSONB,
    created_at TIMESTAMP DEFAULT now(),
    CONSTRAINT fk_entry FOREIGN KEY (entry_id) REFERENCES diary_entries(id) ON DELETE CASCADE
);

-- INDEXES
CREATE INDEX users_email ON users(email);
CREATE INDEX users_email_isActive ON users(email, is_active);
CREATE INDEX diary_user ON diary_entries(user_id);
CREATE INDEX diary_created_at ON diary_entries(created_at);
CREATE INDEX ai_entryId ON ai_insights(entry_id);
CREATE INDEX sentiment ON ai_insights(sentiment);
