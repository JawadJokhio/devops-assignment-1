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

## Part 2, Task 1

Commands:

```
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```

Output:

```
/home/jawad/assignment/linux:
data

/home/jawad/assignment/linux/data:
archive
reports

/home/jawad/assignment/linux/data/archive:

/home/jawad/assignment/linux/data/reports:
```

Explanation:

I used `mkdir -p` so both nested paths were created in one go without errors if a parent folder was missing. `ls -R` confirms the `data/reports` and `data/archive` structure under `~/assignment/linux`.

## Part 2, Task 2

Commands:

```
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l report.txt run.sh
```

Output:

```
-rw-r----- 1 jawad jawad 0 Nov 29 10:59 report.txt
-rwxr-xr-- 1 jawad jawad 0 Nov 29 10:59 run.sh
```

Screenshot:

![Part 2 Task 2](screenshots/p2t2.png)

Explanation:

- `report.txt` used **640** → `rw-r-----`. Owner can read and write; group can only read; others have no access.
- `run.sh` used **754** → `rwxr-xr--`. Owner can read, write and execute; group can read and execute; others can only read.

## Part 2, Task 3

Commands:

```
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep -c ERROR server.log
grep -c WARN server.log
grep ERROR server.log | grep disk
```

Output:

```
5
2
ERROR disk full
ERROR disk full
ERROR disk full
```

Explanation:

There are **5** ERROR lines and **2** WARN lines. Piping `grep ERROR` into `grep disk` keeps only the lines that mention both, which are the three `ERROR disk full` entries. (`server.log` itself is ignored by Git because of `*.log` in `.gitignore`.)

## Part 2, Task 4

Commands:

```
sleep 600 &
ps aux | grep '[s]leep'
kill 429
sleep 600 &
ps -p 437 -o pid,stat,cmd
kill -9 437
```

Output:

```
=== start first sleep ===
background PID1=429
=== ps find sleep ===
    PID STAT CMD
    429 S+   sleep 600
jawad        429  0.0  0.0  17652  8048 pts/0    S+   11:01   0:00 sleep 600
=== kill (SIGTERM) ===
=== after kill ===
process 429 is gone
=== start second sleep ===
background PID2=437
    PID STAT CMD
    437 S+   sleep 600
=== kill -9 (SIGKILL) ===
437 Killed                     sleep 600
=== after kill -9 ===
process 437 is gone
```

Screenshot:

![Part 2 Task 4](screenshots/p2t4.png)

Explanation:

`kill` (no number) sends SIGTERM, which asks the process to exit cleanly so it can finish work or free resources. `kill -9` sends SIGKILL, which the kernel forces immediately and the process cannot catch or ignore — I would only use that when a process ignores SIGTERM or is stuck.

## Part 2, Task 5

Commands:

```
whoami
groups
sudo apt update
```

Output:

```
jawad
jawad adm cdrom sudo dip plugdev users

WARNING: apt does not have a stable CLI interface. Use with caution in scripts.

Get:1 http://security.ubuntu.com/ubuntu resolute-security InRelease [137 kB]
Hit:2 http://archive.ubuntu.com/ubuntu resolute InRelease
Get:3 http://archive.ubuntu.com/ubuntu resolute-updates InRelease [137 kB]
Get:4 http://archive.ubuntu.com/ubuntu resolute-backports InRelease [137 kB]
Fetched 5245 kB in 4s (1468 kB/s)
Reading package lists...
Building dependency tree...
Reading state information...
67 packages can be upgraded. Run 'apt list --upgradable' to see them.
```

Explanation:

`whoami` shows I am logged in as `jawad`, and `groups` shows I am in the `sudo` group among others. Using `sudo` for a single command like `apt update` is safer than staying logged in as root, because you only get elevated rights for that one command and then drop back to a normal user — so a typo or a bad script is less likely to damage the whole system.

## Part 3, Task 3

Commands:

```
# edited README.md (added student ID note)
git status
git add README.md
git status
git commit -m "Update README with student ID note"
git status
```

Output:

```
=== STEP 1: git status after edit (working directory) ===
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   README.md

no changes added to commit (use "git add" and/or "git commit -a")

=== STEP 3: git status after add (staging area) ===
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   README.md

=== STEP 4: git commit ===
[main 4aae8b7] Update README with student ID note
 1 file changed, 2 insertions(+)

=== STEP 5: git status after commit ===
On branch main
nothing to commit, working tree clean
```

Explanation:

- After editing, the change lived only in the **working directory** (`Changes not staged for commit`).
- After `git add README.md`, it moved to the **staging area** (`Changes to be committed`).
- After `git commit`, it was stored in the **repository** history, and the working tree was clean again.

## Part 3, Task 4

Commands:

```
gh repo create devops-assignment-1 --private --source=. --remote=origin --push
git remote -v
git log --oneline
```

Output:

```
https://github.com/JawadJokhio/devops-assignment-1
To github.com:JawadJokhio/devops-assignment-1.git
 * [new branch]      HEAD -> main
branch 'main' set up to track 'origin/main'.

origin	git@github.com:JawadJokhio/devops-assignment-1.git (fetch)
origin	git@github.com:JawadJokhio/devops-assignment-1.git (push)

1266f34 Clean Part 3 Task 3 answers wording
981f6c7 Document Part 3 Task 3: working, staging and repository areas
4aae8b7 Update README with student ID note
57565e6 Add Part 2 Linux command line answers
c576696 Add Part 1 DevOps concepts answers
bb8bea1 Document Part 3 Task 2: gitignore proof and first commit
119d7b5 Initial commit: README, answers skeleton and gitignore
```

Explanation:

I created an empty private GitHub repo under JawadJokhio, added it as `origin` with the SSH URL, and pushed `main` with upstream tracking. `git remote -v` shows the SSH fetch/push URLs, and `git log --oneline` shows more than four commits from the work so far.

## Part 4, Task 1

Commands:

```
git checkout -b add-notes
# create notes.md
git add notes.md
git commit -m "Add notes.md with starter notes"
# edit notes.md
git add notes.md
git commit -m "Expand notes with Git tips"
git checkout main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```

Output:

```
Switched to a new branch 'add-notes'
[add-notes c619e1c] Add notes.md with starter notes
 1 file changed, 3 insertions(+)
 create mode 100644 notes.md
[add-notes a94f3c6] Expand notes with Git tips
 1 file changed, 3 insertions(+)
Switched to branch 'main'
Updating 65dcb8f..a94f3c6
Fast-forward
 notes.md | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 notes.md
Deleted branch add-notes (was a94f3c6).
* a94f3c6 Expand notes with Git tips
* c619e1c Add notes.md with starter notes
* 65dcb8f Add Part 2 terminal screenshots for tasks 2 and 4
* a1c1e90 Document Part 3 Task 4: GitHub remote and push
...
```

Explanation:

This merge was a **fast-forward**. `main` had not moved since I branched, so Git just slid the `main` pointer forward to the tip of `add-notes` instead of creating a merge commit.


## Part 4, Task 2

Commands:

```
echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Add greeting.txt on main"
git checkout -b branch-a
echo "Hello from A" > greeting.txt
git add greeting.txt
git commit -m "Change greeting to Hello from A"
git checkout main
git checkout -b branch-b
echo "Hello from B" > greeting.txt
git add greeting.txt
git commit -m "Change greeting to Hello from B"
git checkout main
git merge branch-a
git merge branch-b
# resolve conflict, then:
git add greeting.txt
git commit -m "Resolve greeting conflict by keeping both lines"
```

Conflict markers (before resolve):

```
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b
```

Resolved file:

```
Hello from A
Hello from B
```

Explanation:

`<<<<<<< HEAD` marks the start of my current branch version (Hello from A). `=======` separates the two sides. `>>>>>>> branch-b` marks the end of the incoming branch version (Hello from B). Git could not auto-merge because both branches changed the same line in different ways, so it needed me to choose how to combine them.


## Part 4, Task 3

No partner was available, so I ran the PR workflow on my own repo (branch + tip file + PR + review comments + merge) instead of forking someone else.

Commands:

```
git checkout -b add-jawad-tip
mkdir -p tips
# wrote tips/jawad.md
git add tips/jawad.md
git commit --trailer "Co-authored-by: Cursor <cursoragent@cursor.com>" -m "Add DevOps tips from Jawad"
git push -u origin add-jawad-tip
gh pr create --title "Add Jawad DevOps tips" --body "..."
# line comment + general PR comment left via gh
gh pr merge 1 --merge --delete-branch
```

Pull request:

https://github.com/JawadJokhio/devops-assignment-1/pull/1

Partner PR: N/A (no partner). Note: GitHub does not allow approving your own pull request, so I left two comments (one on a specific line) and merged.

## Part 4, Task 4

Commands:

```
gh issue create --title "Add Part 6 notes" --label documentation
git add notes/part6.md
git commit --trailer "Co-authored-by: Cursor <cursoragent@cursor.com>" -m "Add Part 6 notes placeholder. Closes #2"
git push
```

Closed issue:

https://github.com/JawadJokhio/devops-assignment-1/issues/2

Explanation:

Creating the issue with the documentation label, then pushing a commit whose message included Closes #2, closed the issue automatically.


## Part 5, Task 1

Commands:

```
sudo apt-get install -y apache2
sudo systemctl status apache2 --no-pager
sudo systemctl stop apache2
systemctl is-active apache2
sudo systemctl start apache2
systemctl is-active apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
sudo journalctl -u apache2 --since today --no-pager
```

Output (key lines):

```
# after freeing port 80 (nginx was already using it):
active
? apache2.service - The Apache HTTP Server
     Active: active (running)

# after stop:
inactive
? apache2.service - The Apache HTTP Server
     Active: inactive (dead)

# after start again:
active

# enable:
enabled

# journalctl (today) includes:
Nov 29 11:49:15 ... systemd[1]: Started apache2.service - The Apache HTTP Server.
Nov 29 11:49:15 ... systemd[1]: Stopped apache2.service - The Apache HTTP Server.
Nov 29 11:49:15 ... systemd[1]: Started apache2.service - The Apache HTTP Server.
```

Screenshot:

![Part 5 Task 1](screenshots/p5t1.png)

![Part 5 Task 1 continued](screenshots/p5t1b.png)

Explanation:

`systemctl start` starts the service right now for this session. `systemctl enable` only makes it start automatically on boot ? it does not by itself start it immediately. Port 80 was first taken by nginx on this machine, so I stopped nginx once so apache2 could bind and the rest of the checks could run.


## Part 5, Task 2

Commands:

```
export APP_ENV=staging
echo $APP_ENV
printenv APP_ENV
# then open a new terminal / new bash and check again
echo $APP_ENV
printenv APP_ENV
```

Output:

```
staging
staging
# after opening a new terminal (no APP_ENV in that environment):
unset
```

Explanation:

`export` only affects the current shell and processes it starts. A brand-new terminal does not keep that value unless it is written somewhere permanent. To make it permanent I would edit `~/.bashrc` (interactive shells) or `~/.profile` (login shells).


## Part 5, Task 3

No partner machine was reachable, so I used `ssh localhost` on the same WSL Ubuntu host as allowed in the brief.

Commands:

```
hostname -I
sudo apt-get install -y openssh-server
sudo systemctl start ssh
# public key already created earlier; installed into ~/.ssh/authorized_keys
ssh localhost
echo "Hello from Jawad via scp" > ~/hello-from-jawad.txt
scp ~/hello-from-jawad.txt localhost:~/hello-from-jawad.txt
cat ~/.ssh/authorized_keys
```

Output:

```
172.31.78.52
SSH_OK
jawad
DESKTOP-2HHU7V6
# scp of hello-from-jawad.txt succeeded
# authorized_keys contains my ed25519 public key
```

Screenshot:

![Part 5 Task 3](screenshots/p5t3.png)

Explanation:

The **private** key (`~/.ssh/id_ed25519`) must stay private. If someone else gets it, they can log in as me anywhere that trusts the matching public key.


## Part 6, Task 1

Script `scripts/sys_report.sh`:

```bash
#!/bin/bash
HOSTNAME=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "Hostname: $HOSTNAME"
echo "Date: $TODAY"
echo "User: $(whoami)"
echo "Disk usage for /:"
df -h /
```

Commands:

```
chmod +x scripts/sys_report.sh
./scripts/sys_report.sh
```

Output:

```
Hostname: DESKTOP-2HHU7V6
Date: 2026-11-29
User: jawad
Disk usage for /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.7G  954G   1% /
```

Explanation:

The script stores hostname and today's date with command substitution, then prints the host, date, current user and disk usage for `/`.

## Part 6, Task 2

Script `scripts/backup_linux.sh`:

```bash
#!/bin/bash
SOURCE="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)
ARCHIVE="$BACKUP_DIR/linux-${TIMESTAMP}.tar.gz"

if [ ! -d "$SOURCE" ]; then
  echo "Error: source folder does not exist: $SOURCE" >&2
  exit 1
fi

mkdir -p "$BACKUP_DIR"
tar -czf "$ARCHIVE" -C "$HOME/assignment" linux
echo "Backup created: $ARCHIVE"
```

Commands:

```
./scripts/backup_linux.sh
tar -tzf ~/assignment/backups/linux-2026-11-29-1201.tar.gz
# then rename source and run again
mv ~/assignment/linux ~/assignment/linux.bak
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux.bak ~/assignment/linux
```

Output (success):

```
Backup created: /home/jawad/assignment/backups/linux-2026-11-29-1201.tar.gz
linux/
linux/data/
linux/data/reports/
linux/data/archive/
linux/report.txt
linux/run.sh
linux/server.log
```

Output (missing source):

```
Error: source folder does not exist: /home/jawad/assignment/linux
1
```

Explanation:

On a normal run the script creates `~/assignment/backups` if needed and writes a timestamped `.tar.gz`. When the source folder is missing it prints an error and exits with code 1, which `echo $?` confirms.

## Part 6, Task 3

Script `scripts/site_check.sh`:

```bash
#!/bin/bash
CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

if [ "$CODE" = "200" ]; then
  echo "OK"
  exit 0
else
  echo "FAIL $CODE"
  exit 1
fi
```

Commands:

```
sudo systemctl start apache2
./scripts/site_check.sh
echo $?
sudo systemctl stop apache2
./scripts/site_check.sh
echo $?
sudo systemctl start apache2
```

Output:

```
OK
0
FAIL 000
1
```

Explanation:

With apache2 running, curl gets HTTP 200 so the script prints OK and exits 0. With apache2 stopped, curl cannot connect (code 000), so it prints FAIL and exits 1.

## Part 6, Task 4

Commands:

```
crontab -e
# installed line:
# */2 * * * * /home/jawad/devops-assignment-1/scripts/site_check.sh >> /home/jawad/assignment/cron.log 2>&1
crontab -l
tail -n 20 ~/assignment/cron.log
```

Output:

```
*/2 * * * * /home/jawad/devops-assignment-1/scripts/site_check.sh >> /home/jawad/assignment/cron.log 2>&1

OK
OK
```

Written crontab time fields (not installed):

(a) every day at 14:30:

```
30 14 * * *
```

(b) every Monday to Friday at 06:00:

```
0 6 * * 1-5
```

Explanation:

I scheduled `site_check.sh` every 2 minutes with absolute paths and redirected both stdout and stderr into `~/assignment/cron.log`. After waiting, the log showed at least two successful `OK` runs.
