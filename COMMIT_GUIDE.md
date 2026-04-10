# Daily Commit Workflow

## One-time setup
```bash
mkdir aiml-balanced-v7 && cd aiml-balanced-v7
git init
git branch -M main
mkdir -p week01 week02 week03 week04 week05 week06 week07 week08 week09 week10 week11 week12
echo "# AI/ML Balanced v7" > README.md
git add . && git commit -m "chore: init repo"
```

## Every morning (07:30)
1. `git pull`
2. `git checkout -b dayXX-description` (e.g., day07-linear-reg)
3. Open the week's notebook from /mnt/data

## During session
- Work in notebook, save plots to `experiments/`
- Write derivation in markdown cell
- Run `pytest tests/` if applicable

## End of session (commit)
```bash
git add week0X/
git commit -m "feat(wX): dayY - <what you built>; add tests, log mlflow run_id"
git push -u origin dayXX-description
# open PR or merge to main
git checkout main && git merge dayXX-description
```

## Friday synthesis
```bash
git commit -m "docs(wX): weekly reflection + mini-project"
git tag wX-complete
```
