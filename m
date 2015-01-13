From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Wrap 'tig' command to add with git to PATH.
Date: Tue, 13 Jan 2015 22:08:23 +0000
Message-ID: <5750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5750
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures that git is added as a run-time dependency of tig and allows tig to find the git command even if git is not installed in the user environment. Fixes #5741.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5750
base-commit: ca1116d29703769c950c0e32d420de1417216c08
