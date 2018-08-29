From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crashplan is broken
Date: Wed, 29 Aug 2018 07:46:05 +0000
Message-ID: <45735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45735
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Crashplan for home users has been shut down as of October 23, 2018.
Crashplan for small business current installer has been removed from download list, and needs to be updated.

### Steps to reproduce
Enable `services.crashplan` or `services.crashplansb`.


## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.65, NixOS, 18.03.133126.4df3426f5a5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/s7wklxxa5xw0sp1rmmgrck9vag7811ph-nixexprs.tar.xz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45735
