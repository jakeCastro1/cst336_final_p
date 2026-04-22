# CST336-Final-Project
All modules are now included. While the package should include every file you need to run the server locally, the .env contains placeholders for the DB and apikey. Did this for security, and so that we can use our own DBs while testing. Currently I have everything set for the TMDb api, so it should require that. Message me if you need help acquiring the key or want to use mine.

## Database schema setup (MySQL)

This project expects a MySQL database with `Users`, `Movies`, and `Watchlist` tables.

1. Create a database:
   ```sql
   CREATE DATABASE movie_watchlist_app CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```
2. Import the schema:
   ```bash
   mysql -u <your_user> -p movie_watchlist_app < database/schema.sql
   ```
3. Set your `.env` values to match:
   - `DB_HOST`
   - `DB_USER`
   - `DB_PASSWORD`
   - `DB_NAME=movie_watchlist_app`
