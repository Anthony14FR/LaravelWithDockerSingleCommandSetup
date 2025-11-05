# Laravel 12 with Docker - Single Command Setup

Modern Docker setup for Laravel 12 with optimized configurations for development and production.

## Stack Versions

- **Laravel**: 12.x (Latest)
- **PHP**: 8.3-fpm
- **Composer**: 2.8.x (Latest stable)
- **Node.js**: 20.x LTS (for Vite)
- **MySQL**: 8.4 LTS
- **Redis**: 7.x Alpine
- **Nginx**: 1.27 Alpine

## Prerequisites

Before you begin, ensure you have installed:
- Docker (>= 20.10)
- Docker Compose (>= 2.0)
- Make (for using the `Makefile` commands)

## Quick Start

1. **Clone the Repository**

   ```sh
   git clone git@github.com:Anthony14FR/LaravelWithDockerSingleCommandSetup.git
   cd LaravelWithDockerSingleCommandSetup
   ```

2. **Run the Setup Command**

   This single command does everything:

   ```sh
   make setup
   ```

   This will:
   - Build Docker images with PHP 8.3, Composer, and Node.js
   - Start MySQL 8.4, Redis 7, and Nginx containers
   - Install Laravel 12 with all dependencies
   - Install NPM packages and build frontend assets with Vite
   - Generate application key
   - Run database migrations

3. **Access Your Application**

   Your Laravel application is now running at:
   - **Web**: http://localhost:8080
   - **Redis**: localhost:6379

## Features

### Core Infrastructure
- **PHP 8.3-FPM**: Latest stable PHP with all required extensions
- **MySQL 8.4 LTS**: Latest long-term support version with optimized authentication
- **Redis 7**: For caching, sessions, and queue management
- **Nginx 1.27**: Optimized web server with security headers and gzip compression

### Laravel Integration
- **Automatic Laravel 12 Installation**: No manual setup required
- **Vite Support**: Modern frontend build tool pre-configured
- **Redis Integration**: Cache and session drivers configured
- **Optimized Configuration**: Production-ready .env settings

### Security Features
- Security headers (X-Frame-Options, X-Content-Type-Options, X-XSS-Protection)
- Protected sensitive files (.env, .git)
- Proper file permissions
- Safe authentication plugin for MySQL

## Makefile Commands

### Setup & Build
- `make setup` - Complete setup (build + install + configure)
- `make build` - Build/rebuild Docker containers
- `make reload` - Restart all services from scratch

### Laravel Commands
- `make key-generate` - Generate Laravel application key
- `make migrate` - Run database migrations
- `make storage-link` - Create storage symbolic link
- `make test` - Run Laravel tests

### Asset Management
- `make npm-install` - Install NPM dependencies
- `make npm-build` - Build production assets with Vite
- `make npm-dev` - Run Vite development server

### Cache & Optimization
- `make cache-clear` - Clear all caches (config, route, view)
- `make optimize` - Cache configurations for production

### Utilities
- `make shell` - Access PHP container shell
- `make logs` - View application logs
- `make down` - Stop and remove all containers

## Directory Structure

```
.
├── Dockerfile              # PHP 8.3 + Composer + Node.js
├── docker-compose.yml      # Services configuration
├── laravel.conf           # Optimized Nginx configuration
├── Makefile               # Command shortcuts
├── .env.example           # Laravel 12 environment template
└── laravel-project/       # Laravel installation (created on setup)
```

## Configuration

### Environment Variables

The `.env.example` file is pre-configured with optimal settings for Laravel 12:
- Redis for cache and sessions
- MySQL 8.4 connection
- Vite configuration
- Laravel 12 specific variables

### Customization

1. **Database**: Edit MySQL credentials in `docker-compose.yml` and `.env.example`
2. **Ports**: Change exposed ports in `docker-compose.yml`
3. **PHP Extensions**: Add extensions in `Dockerfile`
4. **Nginx**: Modify `laravel.conf` for custom server configurations

## Development Workflow

1. **Start development server**:
   ```sh
   make npm-dev
   ```

2. **Make code changes** in `laravel-project/`

3. **Run migrations**:
   ```sh
   make migrate
   ```

4. **Clear cache if needed**:
   ```sh
   make cache-clear
   ```

## Production Deployment

1. Build optimized assets:
   ```sh
   make npm-build
   ```

2. Optimize Laravel:
   ```sh
   make optimize
   ```

3. Set `APP_ENV=production` and `APP_DEBUG=false` in `.env`

## Troubleshooting

### Containers won't start
- Check Docker is running: `docker info`
- Check ports 8080 and 6379 are available
- View logs: `make logs`

### Permission issues
- The Dockerfile sets proper permissions for www-data
- If issues persist, access shell: `make shell`

### Database connection errors
- Ensure MySQL container is running: `docker ps`
- Check credentials match in `.env` and `docker-compose.yml`

### Asset build failures
- Clear node_modules: `docker-compose exec app rm -rf /var/www/html/node_modules`
- Reinstall: `make npm-install`

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is open-sourced under the MIT License.