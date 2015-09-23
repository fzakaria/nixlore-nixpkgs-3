From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_camlp5:_6.12_=E2=86=92_6.14?=
Date: Wed, 23 Sep 2015 05:59:38 +0000
Message-ID: <10014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10014
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in `camlp5` (see http://camlp5.gforge.inria.fr/CHANGES) mostly amount to added compatibility with recent versions of OCaml. It shouldn’t break anything.

Tested locally on Linux x86_64: reverse dependencies of `camlp5` build fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10014
base-commit: 272cd6f7821ed3421cb7642d1967b55372f6e10e
