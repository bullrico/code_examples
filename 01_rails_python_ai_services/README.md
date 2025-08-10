# Rails + Python AI Services Integration Demo

This is a working example of the Rails + FastAPI integration from http://bobbysantiago.com/blog/rails-python-ai-services.

## Quick Start

1. **Start all services:**
```bash
docker compose up -d
```

2. **Services will be available at:**
- FastAPI: http://localhost:8001
- Rails: http://localhost:3000 (takes ~60 seconds to initialize)
- PostgreSQL: localhost:5432

## Testing the Services

### 1. Test FastAPI Health
```bash
curl http://localhost:8001/health
```

### 2. Test FastAPI with Authentication
```bash
# Get auth token
TOKEN=$(echo -n "your-secure-random-secret-here" | sha256sum | cut -d' ' -f1)

# Make authenticated request
curl -X POST http://localhost:8001/analyze-text \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{"text": "This is a test message!"}'
```

### 3. View FastAPI Documentation
Visit: http://localhost:8001/docs

## Architecture

- **FastAPI** (`ai_service/`): Python service for AI processing (mock mode by default)
- **Rails** (auto-generated): Rails API app with Faraday for HTTP calls
- **PostgreSQL**: Database for Rails app

## Files Structure

```
01_rails_python_ai_services/
├── docker-compose.yml       # Service orchestration
├── .env                     # Environment variables
├── ai_service/             # FastAPI service
│   ├── main.py            # FastAPI application
│   ├── requirements.txt   # Python dependencies
│   └── Dockerfile         # FastAPI container
├── rails_app/              # Rails code and configs
│   └── app/               # Custom Rails code
└── models/                 # Directory for AI models (optional)
```

## Configuration

The services use environment variables from `.env`:
- `API_SECRET`: Shared secret for authentication
- `POSTGRES_USER/PASSWORD/DB`: Database credentials

## Mock Mode

By default, FastAPI runs in `MOCK_MODE=true` which returns realistic test responses without requiring an actual AI model. To use a real model:

1. Download a GGUF model to the `models/` directory
2. Set `MOCK_MODE=false` in docker-compose.yml
3. Install llama-cpp-python with GPU support

## Monitoring

```bash
# View logs
docker compose logs -f

# Check specific service
docker compose logs fastapi
docker compose logs rails
```

## Stop Services

```bash
docker compose down

# Remove volumes too
docker compose down -v
```

## Notes

- Rails takes about 60 seconds to initialize on first run
- FastAPI starts immediately and is ready for requests
- The integration uses bearer token authentication between services
- All code from the blog post is included and functional