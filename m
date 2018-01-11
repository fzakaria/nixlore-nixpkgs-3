From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: browserpass does not taltk to firefox 57
Date: Thu, 11 Jan 2018 14:49:35 +0000
Message-ID: <33748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33748
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With `firefox-57`, `browserpass` does not work properly. When clicking on the browserpass icon in firefox, browserpass states 'Error talking to browserpass'

### Steps to reproduce

+ Install browserpass via `programs.browserpass.enable = true`
+ Install firefox via `environment.systemPackages = with pkgs; [ firefox ]`
+ Install browserpass browserplugin via firefox marketplace
+ Click on browserpass icon in firefox

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.9, NixOS, 17.09.2498.a9ffb7b0b5a (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2498.a9ffb7b0b5a"`
 - channels(wucke13): `"nixpkgs-18.03pre121983.fd7953d95f4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33748
