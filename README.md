# Theta Terminal v3 (Dockerized)

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/deploy/theta-terminal-v3?referralCode=qYrEzB&utm_medium=integration&utm_source=template&utm_campaign=generic)

This project provides a Dockerized setup for running **Theta Terminal v3**, the latest version of the market data gateway from [Theta Data](https://thetadata.us/).

Theta Terminal acts as a local server that handles the proprietary protocol for receiving market data, exposing a standard REST API for your applications to consume.

**Note:** This is for **Theta Terminal v3**. If you are looking for v2, this is not the correct repository.
This is an unofficial template and is not affiliated with, endorsed by, or connected to Theta Data. It is a community-provided tool to help deploy the official Theta Terminal software. Users are responsible for ensuring they comply with Theta Data's Terms of Service.

## Documentation

For full details on Theta Terminal and how to use the API, please refer to the official documentation:
[Theta Data v3 Getting Started](https://thetadata.net/docs/Articles/Getting-Started/Getting-Started.html)

## Quick Start

### Prerequisites

- A [Theta Data](https://thetadata.us/) account.
- Either a Theta Data **API key** (recommended) or your **email and password**.

### Environment Variables

Provide **either** `THETADATA_API_KEY` **or** both `THETA_V3_USER` and `THETA_V3_PASS`:

| Variable | Required | Description |
|----------|----------|-------------|
| `THETADATA_API_KEY` | One auth method required | Your Theta Data API key (recommended; takes priority if set). |
| `THETA_V3_USER` | One auth method required | Your Theta Data email address (used if `THETADATA_API_KEY` is not set). |
| `THETA_V3_PASS` | One auth method required | Your Theta Data password (used if `THETADATA_API_KEY` is not set). |
| `THETA_V3_JAR_URL` | Optional | Custom JAR download URL (defaults to `https://downloads.thetadata.us/ThetaTerminalv3.jar`). |

### Local Deployment

You can run this project locally using Docker Compose.

1. **Clone the repository:**
   ```bash
   git clone https://github.com/EzraMoussa/Theta-Terminal-v3.git
   cd Theta-Terminal-v3
   ```

2. **Set your credentials:**
   Using an API key:
   ```bash
   export THETADATA_API_KEY="your_api_key"
   ```
   Or using email and password:
   ```bash
   export THETA_V3_USER="your_email@example.com"
   export THETA_V3_PASS="your_password"
   ```

3. **Run with Docker Compose:**
   ```bash
   docker compose up -d
   ```

   Or inline:
   ```bash
   THETADATA_API_KEY="your_api_key" docker compose up -d
   ```

4. **Access the API:**
   The terminal listens on port **25503**. You can verify it's running by checking the logs or querying `http://127.0.0.1:25503/v3/terminal/mdds/status`.

### Deploy on Railway

This repository is designed to be a **Railway Template**. You can deploy it directly to Railway with a single click.

1. Click the **Deploy on Railway** button at the top of this README.
2. Provide your `THETADATA_API_KEY` or your `THETA_V3_USER` and `THETA_V3_PASS`.
3. Once deployed, your Theta Terminal will be running in the cloud and will automatically fetch the latest version on every deploy or restart.

**Note for Railway Users:**
- This service exposes port `25503`.
- The template includes a `THETA_INTERNAL_URL` variable (`http://${{RAILWAY_PRIVATE_DOMAIN}}:25503`) that other services in your Railway project can reference over Railway's private network. Avoid exposing the terminal publicly unless you add your own authentication layer.

## Project Structure

- `Dockerfile`: Builds the Java 21 JRE runtime environment.
- `entrypoint.sh`: Downloads the latest JAR at startup and configures authentication.
- `docker-compose.yml`: Orchestrates the service for local development.
