From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Enable RTTI for LLVM-3.4
Date: Thu, 11 Jun 2015 14:45:58 +0000
Message-ID: <8289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8289
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RTTI is on for llvm-3.5 and llvm-3.6 already, this makes llvm-3.4 follow suit.
I needed llvm-3.4 RTTI for another package (which I will submit after this and my ocaml PRs make it in).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8289
base-commit: fb19019af7c122b145eb3403dae3fc0a8287671a
