-- USUARIOS Y SEGURIDAD
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    avatar_url VARCHAR(500),
    user_type VARCHAR(20) NOT NULL, -- 'candidate', 'recruiter', 'admin', 'manager'
    is_active BOOLEAN DEFAULT true,
    email_verified BOOLEAN DEFAULT false,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- CANDIDATOS (extiende users)
CREATE TABLE candidates (
    id UUID PRIMARY KEY REFERENCES users(id),
    linkedin_url VARCHAR(500),
    github_url VARCHAR(500),
    portfolio_url VARCHAR(500),
    summary TEXT,
    total_experience INTEGER, -- en meses
    current_salary INTEGER,
    expected_salary INTEGER,
    currency VARCHAR(3) DEFAULT 'USD',
    location VARCHAR(100),
    open_to_work BOOLEAN DEFAULT true,
    profile_completion_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- EMPRESAS
CREATE TABLE companies (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(200),
    tax_id VARCHAR(50), -- RFC para México
    logo_url VARCHAR(500),
    website VARCHAR(200),
    industry VARCHAR(100),
    size VARCHAR(50), -- '1-10', '11-50', '51-200', etc.
    description TEXT,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT NOW()
);

-- RECLUTADORES (extiende users, pertenece a empresa)
CREATE TABLE recruiters (
    id UUID PRIMARY KEY REFERENCES users(id),
    company_id UUID NOT NULL REFERENCES companies(id),
    department VARCHAR(100),
    job_title VARCHAR(100),
    permissions_level VARCHAR(50) DEFAULT 'standard', -- 'standard', 'manager', 'admin'
    can_manage_users BOOLEAN DEFAULT false,
    can_manage_vacancies BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT NOW()
);

-- VACANTES
CREATE TABLE vacancies (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    company_id UUID NOT NULL REFERENCES companies(id),
    created_by UUID NOT NULL REFERENCES recruiters(id),
    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    short_description VARCHAR(500),
    location VARCHAR(100),
    remote_policy VARCHAR(50), -- 'remote', 'hybrid', 'onsite'
    salary_range_min INTEGER,
    salary_range_max INTEGER,
    salary_currency VARCHAR(3) DEFAULT 'USD',
    contract_type VARCHAR(50), -- 'full_time', 'part_time', 'contract', 'internship'
    experience_level VARCHAR(50), -- 'entry', 'mid', 'senior', 'lead'
    status VARCHAR(20) DEFAULT 'draft', -- 'draft', 'published', 'closed', 'archived'
    published_at TIMESTAMP,
    closed_at TIMESTAMP,
    application_count INTEGER DEFAULT 0,
    view_count INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- REQUISITOS DE VACANTES
CREATE TABLE vacancy_requirements (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    vacancy_id UUID NOT NULL REFERENCES vacancies(id) ON DELETE CASCADE,
    requirement_type VARCHAR(20) NOT NULL, -- 'must', 'nice'
    category VARCHAR(50) NOT NULL, -- 'skill', 'education', 'experience', 'certification'
    description TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT NOW()
);

-- APLICACIONES
CREATE TABLE applications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    vacancy_id UUID NOT NULL REFERENCES vacancies(id),
    candidate_id UUID NOT NULL REFERENCES candidates(id),
    status VARCHAR(50) DEFAULT 'applied', -- 'applied', 'reviewed', 'interview', 'rejected', 'accepted'
    applied_at TIMESTAMP DEFAULT NOW(),
    reviewed_at TIMESTAMP,
    reviewed_by UUID REFERENCES recruiters(id),
    application_data JSONB, -- Datos específicos de la aplicación
    cover_letter TEXT,
    source VARCHAR(100), -- 'direct', 'linkedin', 'github', 'referral'
    UNIQUE(vacancy_id, candidate_id) -- Un candidato solo puede aplicar una vez por vacante
);

-- ENTREVISTAS
CREATE TABLE interviews (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    application_id UUID NOT NULL REFERENCES applications(id),
    interview_type VARCHAR(50), -- 'phone', 'video', 'technical', 'cultural'
    scheduled_at TIMESTAMP NOT NULL,
    duration_minutes INTEGER DEFAULT 60,
    status VARCHAR(50) DEFAULT 'scheduled', -- 'scheduled', 'completed', 'cancelled'
    meeting_url VARCHAR(500),
    notes TEXT,
    created_by UUID NOT NULL REFERENCES recruiters(id),
    created_at TIMESTAMP DEFAULT NOW()
);

-- ASISTENTES A ENTREVISTAS (muchos a muchos)
CREATE TABLE interview_attendees (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    interview_id UUID NOT NULL REFERENCES interviews(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id),
    role VARCHAR(50), -- 'interviewer', 'observer', 'recruiter'
    confirmed BOOLEAN DEFAULT false,
    confirmed_at TIMESTAMP
);

-- FEEDBACK DE ENTREVISTAS
CREATE TABLE interview_feedback (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    interview_id UUID NOT NULL REFERENCES interviews(id),
    provided_by UUID NOT NULL REFERENCES users(id),
    rating INTEGER CHECK (rating >= 1 AND rating <= 5),
    strengths TEXT,
    weaknesses TEXT,
    recommendation VARCHAR(50), -- 'strong_yes', 'yes', 'no_strong_no'
    feedback_text TEXT NOT NULL,
    submitted_at TIMESTAMP DEFAULT NOW(),
    UNIQUE(interview_id, provided_by) -- Una evaluación por entrevistador
);

-- HABILIDADES
CREATE TABLE skills (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50), -- 'programming', 'design', 'business', 'language'
    description TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

-- HABILIDADES DE CANDIDATOS
CREATE TABLE candidate_skills (
    candidate_id UUID NOT NULL REFERENCES candidates(id) ON DELETE CASCADE,
    skill_id UUID NOT NULL REFERENCES skills(id),
    proficiency_level VARCHAR(50), -- 'beginner', 'intermediate', 'advanced', 'expert'
    years_of_experience INTEGER,
    is_verified BOOLEAN DEFAULT false,
    verified_at TIMESTAMP,
    PRIMARY KEY (candidate_id, skill_id)
);

-- EXPERIENCIA LABORAL
CREATE TABLE work_experience (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    candidate_id UUID NOT NULL REFERENCES candidates(id) ON DELETE CASCADE,
    company_name VARCHAR(200) NOT NULL,
    job_title VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE, -- NULL si es trabajo actual
    current_job BOOLEAN DEFAULT false,
    description TEXT,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT NOW()
);

-- EDUCACIÓN
CREATE TABLE education (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    candidate_id UUID NOT NULL REFERENCES candidates(id) ON DELETE CASCADE,
    institution VARCHAR(200) NOT NULL,
    degree VARCHAR(200) NOT NULL,
    field_of_study VARCHAR(200),
    start_date DATE NOT NULL,
    end_date DATE,
    grade VARCHAR(50),
    description TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

-- PERMISOS Y ROLES
CREATE TABLE roles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    is_system_role BOOLEAN DEFAULT false,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE permissions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    module VARCHAR(50), -- 'vacancies', 'candidates', 'interviews', 'billing'
    action VARCHAR(50) -- 'create', 'read', 'update', 'delete', 'manage'
);

CREATE TABLE role_permissions (
    role_id UUID NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
    permission_id UUID NOT NULL REFERENCES permissions(id) ON DELETE CASCADE,
    PRIMARY KEY (role_id, permission_id)
);

CREATE TABLE user_roles (
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role_id UUID NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
    assigned_at TIMESTAMP DEFAULT NOW(),
    assigned_by UUID REFERENCES users(id),
    PRIMARY KEY (user_id, role_id)
);

-- ÍNDICES PARA PERFORMANCE
CREATE INDEX idx_vacancies_company_status ON vacancies(company_id, status);
CREATE INDEX idx_applications_vacancy_status ON applications(vacancy_id, status);
CREATE INDEX idx_applications_candidate_status ON applications(candidate_id, status);
CREATE INDEX idx_interviews_scheduled ON interviews(scheduled_at, status);
CREATE INDEX idx_candidates_location ON candidates(location) WHERE open_to_work = true;
CREATE INDEX idx_vacancies_location_remote ON vacancies(location, remote_policy, status) WHERE status = 'published';