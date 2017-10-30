From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add a branch-restore.sh script for restoring branches after accidental deletion
Date: Mon, 30 Oct 2017 16:05:13 +0000
Message-ID: <30976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30976
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has happened a few times that branches get accidentally deleted in
mass. This script pushes all branches that are known to be at `origin`
and pushes them back to `origin`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30976
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
