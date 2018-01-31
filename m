From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Machine does not finish shutdown using `shutdown`
Date: Wed, 31 Jan 2018 22:45:50 +0000
Message-ID: <34476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34476
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Shutting down my machine with `sudo shutown` or `sudo reboot` does not work - it hangs at "Reached target shutdown".

However, `systemctl poweroff` and `systemctl reboot` *do* work, somewhat surprisingly.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.77, NixOS, 18.03pre126246.a4f433c03cc (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre126246.a4f433c03cc"`
 - channels(michael): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34476
