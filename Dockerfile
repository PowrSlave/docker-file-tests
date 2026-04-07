# Vulnerable Dockerfile with old Node version and security issues
FROM node:8.11.3

# Hardcoded secrets - BAD PRACTICE
ENV AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE
ENV AWS_SECRET_ACCESS_KEY=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
ENV DATABASE_PASSWORD=super_secret_password123
ENV API_TOKEN=ghp_1234567890abcdefghijklmnopqrstuvwxyz

# Running as root (no USER directive)
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies with npm (vulnerable version)
RUN npm install

# Hardcoded database connection string
ENV DATABASE_URL=postgresql://admin:Pa$$w0rd@prod-db.example.com:5432/maindb

# Copy application code
COPY . .

# Expose commonly attacked port
EXPOSE 3000

# Slack webhook in plain text
ENV SLACK_WEBHOOK=https://hooks.slack.com/services/T00000000/B00000000/XXXXXXXXXXXXXXXXXXXX

# Twitter API keys
ENV TWITTER_API_KEY=xvz1evFS4wEEPTGEFPHBog
ENV TWITTER_API_SECRET=L8qq9PZyRg6ieKGEKhZolGC0vJWLw8iEJ88DRdyOg

# Running as root user
CMD ["node", "server.js"]
