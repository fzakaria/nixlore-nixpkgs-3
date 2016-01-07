From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-matplotlib: optionally install tests
Date: Thu, 07 Jan 2016 22:57:25 +0000
Message-ID: <12218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12218
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests typically are not needed and avoiding their installation by default saves 55–60MB.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12218
base-commit: 506b491edd4937df63a2594a5d14b86d9e870710
