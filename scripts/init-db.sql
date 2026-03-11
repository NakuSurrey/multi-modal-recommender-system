-- ============================================
-- Multi-Modal Recommender System
-- Database Initialization
-- ============================================

-- Products table (central registry)
CREATE TABLE IF NOT EXISTS products (
    product_id VARCHAR(50) PRIMARY KEY,
    title TEXT,
    description TEXT,
    category VARCHAR(255),
    brand VARCHAR(255),
    price DECIMAL(10, 2),
    material VARCHAR(255),
    color VARCHAR(100),
    image_url TEXT,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Processing status tracker
CREATE TABLE IF NOT EXISTS processing_status (
    product_id VARCHAR(50) PRIMARY KEY REFERENCES products(product_id),
    ingestion_status VARCHAR(20) DEFAULT 'pending',   -- pending | completed | failed
    cv_status VARCHAR(20) DEFAULT 'pending',           -- pending | processing | completed | failed
    nlp_status VARCHAR(20) DEFAULT 'pending',          -- pending | processing | completed | failed
    kg_status VARCHAR(20) DEFAULT 'pending',           -- pending | completed | failed
    vector_status VARCHAR(20) DEFAULT 'pending',       -- pending | indexed | failed
    cv_processed_at TIMESTAMP,
    nlp_processed_at TIMESTAMP,
    kg_processed_at TIMESTAMP,
    vector_indexed_at TIMESTAMP,
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Reviews table
CREATE TABLE IF NOT EXISTS reviews (
    review_id SERIAL PRIMARY KEY,
    product_id VARCHAR(50) REFERENCES products(product_id),
    reviewer_id VARCHAR(100),
    rating DECIMAL(2, 1),
    review_text TEXT,
    helpful_votes INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Sentiment scores (from NLP worker)
CREATE TABLE IF NOT EXISTS sentiment_scores (
    product_id VARCHAR(50) PRIMARY KEY REFERENCES products(product_id),
    sentiment_score DECIMAL(4, 3),  -- -1.000 to +1.000
    confidence DECIMAL(4, 3),
    processed_at TIMESTAMP DEFAULT NOW()
);

-- Dead Letter Queue (failed records)
CREATE TABLE IF NOT EXISTS dead_letter_queue (
    id SERIAL PRIMARY KEY,
    product_id VARCHAR(50),
    phase VARCHAR(50),          -- ingestion | cv | nlp | kg | vector
    error_message TEXT,
    error_details TEXT,
    retry_count INT DEFAULT 0,
    max_retries INT DEFAULT 3,
    status VARCHAR(20) DEFAULT 'pending',  -- pending | retrying | resolved | abandoned
    created_at TIMESTAMP DEFAULT NOW(),
    resolved_at TIMESTAMP
);

-- Recommendation logs (for monitoring & A/B testing)
CREATE TABLE IF NOT EXISTS recommendation_logs (
    id SERIAL PRIMARY KEY,
    session_id VARCHAR(100),
    source_product_id VARCHAR(50),
    recommended_product_id VARCHAR(50),
    rank_position INT,
    score DECIMAL(6, 4),
    explanation TEXT,
    cv_contribution DECIMAL(4, 3),
    nlp_contribution DECIMAL(4, 3),
    kg_contribution DECIMAL(4, 3),
    ab_group VARCHAR(20),       -- multi_modal | popularity_only
    was_clicked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Indexes for performance
CREATE INDEX IF NOT EXISTS idx_processing_cv ON processing_status(cv_status);
CREATE INDEX IF NOT EXISTS idx_processing_nlp ON processing_status(nlp_status);
CREATE INDEX IF NOT EXISTS idx_products_category ON products(category);
CREATE INDEX IF NOT EXISTS idx_products_brand ON products(brand);
CREATE INDEX IF NOT EXISTS idx_reviews_product ON reviews(product_id);
CREATE INDEX IF NOT EXISTS idx_dlq_status ON dead_letter_queue(status, phase);
CREATE INDEX IF NOT EXISTS idx_reclogs_session ON recommendation_logs(session_id);
CREATE INDEX IF NOT EXISTS idx_reclogs_created ON recommendation_logs(created_at);
