From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Upgrade Rust compiler
Date: Mon, 02 Mar 2015 05:46:32 +0000
Message-ID: <6623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6623
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request:
- abstracts common parts of rustc derivations into a function
- consolidates patch necessary for rust to compile on nix
- racer still compiles and runs, albeit specifically against alpha1 so nothing should have changed
- updated master to rust head as of March 1
- add Rust alpha2

All three versions of the rust compiler compile on x86-64. I am setting up an x86 vm now to verify things still compile on it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6623
base-commit: c97d7819ab5f4169509c6c27e1d65474d0ee4e94
