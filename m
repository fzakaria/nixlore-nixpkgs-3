From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Skarnet refactor
Date: Fri, 28 Nov 2014 19:20:37 +0000
Message-ID: <5168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5168
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. refactor common configuration of the skarnet.org build system (configured by editing files in `conf-compile` directory)
2. use `cc` rather than `gcc` to build on darwin with clang

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5168
base-commit: c37611f3e5a35ecfa349362d432708176e1c6fb5
