From: "reallynasty" <reallynasty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teamviewer cannot be linked to an account
Date: Mon, 29 Apr 2019 09:59:55 +0000
Message-ID: <60411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60411
X-GitHub-Login: reallynasty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While the software installs correctly and starts, it always sais "Not ready, please check your connectivity", and doesn't allow be to link it with my TeamViewer account.

### Steps to reproduce

nix run nixpkgs.teamviewer -c teamviewer

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172361.cf3e277dd0b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172361.cf3e277dd0b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60411
