From: "sjourdois" <sjourdois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python: pygal: 2.0.8 -> 2.0.10
Date: Sun, 08 Nov 2015 22:58:30 +0000
Message-ID: <10906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10906
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update and remove patches (my patches got pulled by upstream).
Also some style fixes (fetchurl -> fetchFromGitHub, unneeded parenthesis).
Add myself as maintainer.
Disable pypy checks (one check is failing sometimes).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10906
base-commit: 6fa6ff9e2517dbc28fd0744b493c8a6b672dfa2c
