From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_llvmPackages=5F7.clang-unwrapped:_don=E2=80=99t_lin?= =?utf-8?q?k_to_libatomic_on_darwin?=
Date: Sat, 09 Feb 2019 18:43:10 +0000
Message-ID: <55489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55489
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Not sure why this is needed, but it fixed clang/llvm builds on macOS. Comment left about this in LLVM:

https://reviews.llvm.org/D44248#1391798

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55489
base-commit: 64825dfd26ace38ffa2c0de971a5fafb87fdfd30
