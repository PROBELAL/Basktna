# Basktna

Basktna is being developed in five feature parts. The current upload adds the project setup and **FR-01 Meals Catalog** under [`meal-generator/`](meal-generator/).

## Part 1: Meals Catalog

See [`meal-generator/README.md`](meal-generator/README.md) for setup and run instructions and [`meal-generator/PART-1-README.md`](meal-generator/PART-1-README.md) for the Part 1 scope.

Quick start (requires Node.js 22 and MongoDB):

1. Copy `meal-generator/backend/.env.example` to `meal-generator/backend/.env` and set `MONGO_URI`.
2. In one terminal, run `cd meal-generator/backend && npm ci && npm start`.
3. In another terminal, run `cd meal-generator/frontend && npm ci && npm run dev`.

The API listens on port 5000 and the Vite frontend on port 5173.

## CI/CD

GitHub Actions definitions are in [`/.github/workflows`](.github/workflows/):

- **CI** runs backend tests against a temporary MongoDB, builds the frontend, and checks the Docker image build on pushes and pull requests.
- **CD** publishes `ghcr.io/<owner>/<repo>` after a successful CI run on `main`, or when a `v*` tag is pushed. It can optionally call a Render deploy hook configured as the `RENDER_DEPLOY_HOOK_URL` repository secret.

After the first successful workflow run, configure branch protection for `main` and require the **Backend tests**, **Frontend build**, and **Docker image builds** checks before merging. Publishing to GHCR uses the repository's `GITHUB_TOKEN`; no registry password is required.

## Issues and contributions

Use the issue forms in [`.github/ISSUE_TEMPLATE`](.github/ISSUE_TEMPLATE/) for bugs, feature requests, and tasks. The pull request checklist is in [`.github/pull_request_template.md`](.github/pull_request_template.md).

To ensure the standard labels exist and create any missing starter tasks, run once or again safely:

```bash
bash .github/create-issues.sh
```

The script checks existing issue titles before creating tasks, so it does not duplicate the Part 1–5 issues already in this repository.
