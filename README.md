# NexRide server (deploy package)

This repository deploys the NexRide API to Render.

- `nexride-backend.tar.gz`: the server code (the `backend` folder of the project)
- `Dockerfile`: unpacks and runs it
- `render.yaml`: Render Blueprint (database, Redis, API in Singapore)
- `nexride-app.zip`: the full project (server, rider app, driver app, admin panel, docs)

To update the server, replace `nexride-backend.tar.gz` with a new one and commit. Render redeploys automatically.
