From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] solvespace: remove stray newline escape
Date: Tue, 10 Oct 2017 10:03:35 +0000
Message-ID: <30273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30273
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, when I wrote this derivation, I deleted a line and forgot to take out the escape. Doesn't seem to hurt the build, but it shouldn't be there either.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30273
base-commit: a936d9d6dc31659dbf8115612a0e7efffacb892c
