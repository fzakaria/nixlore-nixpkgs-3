From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam runtime does not build
Date: Thu, 18 Apr 2019 18:47:21 +0000
Message-ID: <59851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59851
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Steam runtime has been updated, so the old packages are unable to be fetched and return 404 errors.

### Steps to reproduce

Attempt to install Steam while on the unstable channel.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.7, NixOS, 19.09pre175916.1fc591f9a5b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre175916.1fc591f9a5b"`
 - channels(dmitry): `"nixos-19.09pre173080.1222e289b50"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59851
