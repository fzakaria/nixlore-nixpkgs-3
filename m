From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: udiskie doesn't build on nixos-unstable
Date: Sun, 03 Mar 2019 07:24:29 +0000
Message-ID: <56771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56771
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Here is a log of `nix build udiskie -f channel:nixos-unstable `
[udiskie.log](https://github.com/NixOS/nixpkgs/files/2922856/udiskie.log)

CC @AndersonTorres 

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.12, NixOS, 19.09.git.e0f1c42 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(teto): `"nixos-18.09, nixos-unstable"`
 - nixpkgs: `/home/teto/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56771
