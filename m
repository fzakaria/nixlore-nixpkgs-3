From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Bump to rustc stable 1.37.0 (eae3437df 2019-08-13)
Date: Wed, 28 Aug 2019 20:24:52 +0000
Message-ID: <67649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67649
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Simply bumping versions in `pkgs/development/compilers/rust/{bootstrap.nix,rustc.nix}` and specifying `CARGO_HOME=$TMPDIR` (#61194) will cause build failure related to LLVM.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67649
