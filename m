From: "qmmdb" <qmmdb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.compiler.ghcjs install fails on darwin
Date: Fri, 12 Jan 2018 04:07:15 +0000
Message-ID: <33768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33768
X-GitHub-Login: qmmdb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://gist.github.com/qmmdb/3bb39f0b78a9c5da1916172ececb86fd
```
ld: library not found for -lncurses
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
`clang' failed in phase `Linker'. (Exit code: 1)
```


### Steps to reproduce

Run `nix-shell -p haskell.compiler.ghcjs`


## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixpkgs-18.03pre125021.73a01aa028c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33768
