From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamviewer .deb cannot be downloaded
Date: Fri, 01 Dec 2017 03:10:46 +0000
Message-ID: <32218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32218
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When updating `teamviewer` to the newest version (`12.0.76279`), it fails with the following message:

```
curl: (22) The requested URL returned error: 404 
error: cannot download teamviewer_12.0.76279_i386.deb from any mirror
```


### Steps to reproduce
1. Update teamviewer to newest version. Ex: `nixos-rebuild switch --upgrade
`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.65, NixOS, 17.09.2182.7f6f0c49f0 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre121706.b9347167822"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32218
