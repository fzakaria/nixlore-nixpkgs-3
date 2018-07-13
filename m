From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firejail --help doesn't work
Date: Fri, 13 Jul 2018 15:43:29 +0000
Message-ID: <43487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43487
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Error mkdir: util.c:836 create_empty_dir_as_root: Permission denied
```

### Steps to reproduce
`firejail --help`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.git.411cc55 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43487
