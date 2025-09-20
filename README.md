# PostgreSQL Backup and Recovery System

A PostgreSQL backup and recovery system task for terminal-bench that creates compressed database backups and restores them with proper error handling and comprehensive testing.

## What It Does

- **Backup**: Creates compressed database backups with timestamp naming (`backup_YYYY-MM-DD_HH-MM-SS.sql.gz`)
- **Restore**: Restores databases from backup files with validation
- **Error Handling**: Proper exit codes and error messages for connection issues, missing files, etc.
- **Testing**: Comprehensive test suite to verify functionality

## Task Structure

```
.
├── task.yaml               # Task configuration and instructions
├── docker-compose.yaml     # PostgreSQL + client containers
├── Dockerfile             # Client container with PostgreSQL tools
├── scripts/init.sql       # Sample database initialization
├── solution.sh            # Reference solution script
├── run-tests.sh           # Test runner with dependencies
└── tests/test_outputs.py  # Comprehensive test suite
```

## Manual Development Testing

### Setup

```bash
# Start containers
docker compose up -d --build

# Run solution to create scripts
docker compose exec client bash /workspace/solution.sh
```

### Test Scripts Manually

```bash
# Create backup
docker compose exec client /app/backup.sh

# List backups
docker compose exec client ls -la /app/backups/

# Restore from backup
docker compose exec client /app/restore.sh /app/backups/backup_2025-XX-XX_XX-XX-XX.sql.gz
```

### Run Tests Manually

```bash
# Copy tests to expected location for manual testing
docker compose exec client bash -c "
  mkdir -p /tests && cp /workspace/tests/test_outputs.py /tests/
  export TEST_DIR=/tests
  cd /workspace && bash run-tests.sh
"
```

## Task Requirements

The task creates two scripts:

1. **`/app/backup.sh`** - Creates timestamped compressed database backups
2. **`/app/restore.sh <backup_file>`** - Restores database from backup file

Both scripts must:

- Handle database connection errors properly
- Return appropriate exit codes (0 for success, 1 for failure)
- Provide clear error messages
- Validate inputs and file formats

## Database Configuration

- **Host**: `db` (Docker service name)
- **Database**: `testdb`
- **User**: `testuser`
- **Password**: `testpass`

## Sample Data

The database is initialized with a `users` table:

```sql
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Sample data
INSERT INTO users (name, email) VALUES
    ('John Doe', 'john.doe@example.com'),
    ('Jane Smith', 'jane.smith@example.com'),
    ('Bob Wilson', 'bob.wilson@example.com');
```

## Test Coverage

The test suite verifies:

- Script existence and executability
- Backup directory creation
- Database connectivity
- Initial data presence
- Backup file creation and naming format
- File compression validation
- Error handling for missing files and wrong extensions
- Complete backup/restore cycle data integrity
- Connection error handling
- Multiple backup timestamp uniqueness
