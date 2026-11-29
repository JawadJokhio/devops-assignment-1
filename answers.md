# Answers

## Part 1, Task 1

Two problems I see in this setup:

1. **Dev and Ops are siloed.** Developers finish work in two weeks, but Ops only ships every three months. That huge gap means features sit unused and feedback comes late. By the time something reaches production, the people who wrote it have already moved on.

2. **Blame instead of shared ownership.** When a release breaks, Ops points at developers. That kills trust and people start hiding problems instead of fixing them together.

How DevOps helps:

- For the first problem, DevOps pushes smaller, more frequent releases (CI/CD). Devs and Ops share the same pipeline, so work does not pile up for a quarterly “big bang” deploy.
- For the second, DevOps builds a blameless culture and shared responsibility for the whole lifecycle. Failures become learning moments (postmortems, monitoring, better tests), not finger-pointing contests.

## Part 1, Task 2

Eight stages of the DevOps lifecycle, in order, with one free tool we use in this course:

| Stage | Free tool from the course |
|---|---|
| 1. Plan | GitHub Issues |
| 2. Code | Git / VS Code |
| 3. Build | GitHub Actions (or a simple build script) |
| 4. Test | Bash / curl checks (and unit tests where we write them) |
| 5. Release | Git tags / GitHub Releases |
| 6. Deploy | systemd / SSH + scp |
| 7. Operate | Linux systemd services (e.g. apache2) |
| 8. Monitor | journalctl / cron health checks |

## Part 1, Task 3

One concrete CALMS action our student team could take:

- **Culture:** Run a short blameless review after a failed demo instead of blaming whoever last pushed.
- **Automation:** Put a script in CI (or a local `site_check.sh` + cron) so we do not check the server by hand every time.
- **Lean:** Ship one small change per PR instead of dumping a whole week of work in one go.
- **Measurement:** Track how long it takes from “PR opened” to “merged and running” for a couple of weeks.
- **Sharing:** Keep notes in the repo (`tips/`, README, answers) so the next teammate can repeat what worked.

## Part 1, Task 4

**(a) Four DORA metrics**

| Metric | Speed or stability? |
|---|---|
| Deployment Frequency | Speed |
| Lead Time for Changes | Speed |
| Change Failure Rate | Stability |
| Time to Restore Service (MTTR) | Stability |

**(b) Match each practice to one of the Three Ways**

| Practice | Way |
|---|---|
| An automated test that fails a push within minutes | **Feedback** |
| A blameless review after an outage | **Continual learning** |
| Releasing small changes every day instead of one big release every quarter | **Flow** |

---

## Part 3, Task 1

Commands:

```
mkdir devops-assignment-1
cd devops-assignment-1
git init -b main
git config user.name "Jawad Akhtar"
git config user.email "jawadakhtar191.ja@gmail.com"
git config user.name
git config user.email
```

Output:

```
Initialized empty Git repository in /home/jawad/devops-assignment-1/.git/
Jawad Akhtar
jawadakhtar191.ja@gmail.com
```

Explanation:

I created the assignment folder in my home directory and initialised Git with `main` as the default branch. I set my name and email locally for this repo so commits are attributed to me (student ID 15379).

## Part 3, Task 2

Commands:

```
# create tracked files
# README.md, answers.md, .gitignore (contents written in editor)

printf 'sample log\n' > server.log
mkdir -p tmp
echo 'temp file' > tmp/scratch.txt
echo 'SECRET=demo' > .env
git status
git add README.md answers.md .gitignore
git status
git commit -m "Initial commit: README, answers skeleton and gitignore"
```

Output:

```
=== git status (before add) ===
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	.gitignore
	README.md
	answers.md

nothing added to commit but untracked files present (use "git add" to track)

=== git status (after add) ===
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
	new file:   .gitignore
	new file:   README.md
	new file:   answers.md

=== commit ===
[main (root-commit) 119d7b5] Initial commit: README, answers skeleton and gitignore
 3 files changed, 39 insertions(+)
 create mode 100755 .gitignore
 create mode 100755 README.md
 create mode 100755 answers.md
```

Explanation:

I added a `.gitignore` that covers `*.log`, `tmp/` and `.env`. After creating `server.log`, a file under `tmp/`, and `.env`, none of them showed up in `git status`, which is what we want — only the three project files were listed and committed.
