From: "tcosmo" <tcosmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install Jupyterlab with python 3.7
Date: Wed, 24 Apr 2019 10:59:23 +0000
Message-ID: <60154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60154
X-GitHub-Login: tcosmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Jupyterlab builder fails on python37 with the error:

`Collecting jupyterlab-server<0.3.0,>=0.2.0 (from jupyterlab==0.35.4)
  Could not find a version that satisfies the requirement jupyterlab-server<0.3.0,>=0.2.0 (from jupyterlab==0.35.4) (from versions: )
No matching distribution found for jupyterlab-server<0.3.0,>=0.2.0 (from jupyterlab==0.35.4)
builder for '/nix/store/cjb48hbc1x4k5y9wd9r0s52basz0xjz5-python3.7-jupyterlab-0.35.4.drv' failed with exit code 1
`

Any ideas?

### Steps to reproduce

` nix-shell -p python37Packages.jupyterlab`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.104, NixOS, 19.09pre176329.d2602779281 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre176329.d2602779281"`
 - channels(cosmo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60154
