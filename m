From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] resolve issue #2308
Date: Sun, 11 May 2014 19:57:52 +0000
Message-ID: <2619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2619
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves issue #2308: use is-enabled to check for service existence. This version of systemd exits with 0 when using status on non-existent units. Previous version would exit with non-zero.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2619
base-commit: c202f6b09d48de31587525e1350201548935f9e9
