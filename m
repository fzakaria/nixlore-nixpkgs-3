From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden-cli 1.7.4: build failed
Date: Sat, 15 Jun 2019 14:12:17 +0000
Message-ID: <63158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63158
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

bitwarden-cli 1.7.4 don't build on unstable

### Steps to reproduce

nix-env -iA nixos.bitwarden-cli

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.50, NixOS, 19.09pre182743.7815c86c104 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(kjuvi): `""`
 - channels(root): `"nixos-19.09pre182743.7815c86c104"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63158
