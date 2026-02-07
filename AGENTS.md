## Git Workflow

- After every completed task or logical stopping point, run the full sync cycle:
  1. Commit all changes with a clear, descriptive message explaining what was done and why
  2. Pull from the remote with rebase (`git pull --rebase`)
  3. Push to the remote (`git push`)
- If the rebase produces conflicts, resolve them, then continue the rebase and push
- Ensure the working directory is clean and in sync with the remote before ending your session
