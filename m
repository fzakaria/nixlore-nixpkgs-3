From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: micro: -version commit hash missing
Date: Thu, 17 Jan 2019 16:25:03 +0000
Message-ID: <54192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54192
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [ISSUE_TEMPLATE](https://github.com/zyedidia/micro/blob/master/.github/ISSUE_TEMPLATE) of micro want's the commit hash. It is broken on NixOS!

### Steps to reproduce

```
$ nix run -f channel:nixos-unstable micro -c micro -version
Version: 1.4.1
Commit hash: Unknown
Compiled on Unknown
```

/cc maintainer @dtzWill 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1853.c2950341d03 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1853.c2950341d03, nixos-hardware, nixos-unstable-19.03pre165037.eebd1a92637"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54192
