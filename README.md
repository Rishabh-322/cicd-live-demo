# CI/CD Demo

A small static website demonstrating automated integration checks and deployment using GitHub Actions, Docker and GitHub Pages.

## Pipeline

A push to `main` triggers a GitHub-hosted Ubuntu runner. The first job checks out the source, builds an Nginx image, starts a container and smoke-tests the HTTP response and page content. It uploads the tested static files as a Pages artifact. The second job publishes those files only when the first job succeeds.

Docker is used for testing, not as the production hosting platform. GitHub Pages serves the static HTML directly. The ephemeral test container is discarded with the hosted runner.

## Setup

1. Create a public GitHub repository with a README and clone it.
2. Enable Settings > Pages > Build and deployment > Source > GitHub Actions.
3. Copy this project's files, including `.github`, into the cloned repository.
4. Commit and push to `main`. Open Actions to inspect the workflow and use its deployment URL to visit the website.

## Demo

Change `Version 1.0` to `Version 2.0` in `site/index.html`, commit and push. Observe the new run, then open the deployment URL. To demonstrate a failed test, change the welcome heading temporarily, push, and observe the skipped deployment. Restore it afterwards.

## Optional local test

From the repository root:

```bash
docker build -t cicd-demo .
docker run --rm -d --name cicd-demo-local -p 127.0.0.1:8080:80 cicd-demo
bash scripts/smoke-test.sh
docker stop cicd-demo-local
```

Reference: https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages
