setup: build laravel-setup key-generate migrate npm-build

build:
	docker-compose down -v
	docker-compose up -d --build

laravel-setup: laravel-install update-env npm-install

laravel-install:
	[ -d "laravel-project" ] || (mkdir -p laravel-project && composer create-project --prefer-dist laravel/laravel:"^12.0" laravel-project)
	cd laravel-project && composer install

update-env:
	cp .env.example laravel-project/.env

npm-install:
	docker-compose exec app npm install --prefix /var/www/html

npm-build:
	docker-compose exec app npm run build --prefix /var/www/html

npm-dev:
	docker-compose exec app npm run dev --prefix /var/www/html

key-generate:
	docker-compose exec app php artisan key:generate

migrate:
	docker-compose exec app php artisan migrate

storage-link:
	docker-compose exec app php artisan storage:link

cache-clear:
	docker-compose exec app php artisan cache:clear
	docker-compose exec app php artisan config:clear
	docker-compose exec app php artisan route:clear
	docker-compose exec app php artisan view:clear

optimize:
	docker-compose exec app php artisan config:cache
	docker-compose exec app php artisan route:cache
	docker-compose exec app php artisan view:cache

down:
	docker-compose down -v

reload: down build

shell:
	docker-compose exec app bash

logs:
	docker-compose logs -f app

test:
	docker-compose exec app php artisan test
