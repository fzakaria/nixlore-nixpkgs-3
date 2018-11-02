From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome-unstable broken: error loading shared libraries: libatspi.so.0
Date: Fri, 02 Nov 2018 08:53:05 +0000
Message-ID: <49634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49634
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`$ google-chrome-unstable`

`/nix/store/8qnr5zbdvip0wy7playvi52hhbwls1dj-google-chrome-dev-71.0.3559.6/share/google/chrome-unstable/google-chrome-unstable: error while loading shared libraries: libatspi.so.0: cannot open shared object file: No such file or directory`


nixpkgs rev = [c70ad805d216f18f91d2b0786b4ce248917153bb](https://github.com/nixos/nixpkgs/commits/c70ad805d216f18f91d2b0786b4ce248917153bb)

### Steps to reproduce

`nix-env -iA google-chrome-unstable`, then try to execute it.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0, NixOS, 19.03.git.c78fbc91870 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49634
