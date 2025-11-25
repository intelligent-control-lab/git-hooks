# 🧩 git-hooks

Reusable Git hook templates to help enforce safe and consistent workflows across repositories.  
These hooks prevent accidental pushes to `main` and encourage the use of feature branches and pull requests.

---

## 🚀 Features

- **Pre-push protection:** Blocks direct pushes to `main`.
- **Easy installation:** One-step setup script copies and activates all hooks locally.
- **Reusable design:** Can be added as a submodule to any repository.

---

## ⚙️ Setup Options

### 🔹 Add as a Git Submodule 
To reuse these hooks across multiple repositories, the first time you set up

```bash
git submodule add git@github.com:intelligent-control-lab/git-hooks.git git-hooks
git submodule update --init --recursive
cd git-hooks
./install-hooks.sh
```

After this initial setup, the relationship between your main repo and git-hooks is saved permanently.

🧩 On future clones (for you or students)

Anyone who later clones your main repository only needs to run:

```bash
git submodule update --init --recursive
cd git-hooks
./install-hooks.sh
```
No need to run `git submodule add` again — that’s only for creating the link the first time.


🧪 Test Your Setup

1.	Switch to main and try pushing:

```bash
git checkout main
git push
```

You should see:
```bash
🚫 Direct pushes to main are not allowed.
Please create a feature branch.
```
2.	Now create a feature branch:

```bash
git checkout -b feature/test
git push --set-upstream origin feature/test
```
The push should succeed normally.

🧰 Repository Structure

git-hooks/

├── pre-push            # Hook script that blocks direct pushes to main

├── install-hooks.sh     # Installation script for local setup

└── README.md            # This file

💡 Notes

	•	The hooks live locally (under .git/hooks) and are not committed with your project.

	•	If you reclone or reset your repository, re-run install-hooks.sh.
	•	You can extend this repo with more hooks (e.g., lint checks, test runners, etc.) as your workflow grows.

⸻
