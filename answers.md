# Answers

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
