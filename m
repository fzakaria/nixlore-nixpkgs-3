From: "xurei" <xurei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Compass is missing ruby dependency
Date: Tue, 10 Apr 2018 14:43:35 +0000
Message-ID: <38688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38688
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not sure it's on purpose or not, but compass misses a runtime dependency on ruby.

### Steps to reproduce

Install compass without ruby in NixOS.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3204.d16ffa15090 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3204.d16ffa15090"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38688
