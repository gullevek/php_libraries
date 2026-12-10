default:

audit:
	cd www && composer audit --no-dev --no-scripts --no-plugins --no-interaction
# always run composer update on self and www
# www uses a classmap on lib/, dump-autoload picks up new classes
update:
	composer update
	cd www && composer update
	cd www && composer dump-autoload
	cd www && composer audit --no-dev --no-scripts --no-plugins --no-interaction

check: audit format-check lint test
# no format-check, as this is slow
check-quick: audit lint test

format-check: audit
	composer run-script format-check

format: audit
	composer run-script format

lint: audit
	composer run-script phan
	composer run-script phpstan

lint-phan: audit
	composer run-script phan

lint-phpstan: audit
	composer run-script phpstan

# Tests
test: audit
	composer test

# copy to composer build folder
copy: check
	4dev/composer/sync-to-composer-all-folder.sh go

.PHONY: update audit format-check format lint lint-phan lint-phpstan test copy check check-quick
