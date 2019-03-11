From: "nathantalewis" <nathantalewis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnucash: No suitable backend for sqlite save files
Date: Mon, 11 Mar 2019 20:29:31 +0000
Message-ID: <57445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57445
X-GitHub-Login: nathantalewis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using gnucash-3.2, I am trying to open a save file that is in the sqlite format. I get a `No suitable backend was found for <filename>.` error. Also, when going to "Save as..." from the File menu, the only Data Format available in the dropdown is `xml`.

### Steps to reproduce
Open gnucash, go to File > Save As..., try to select the sqlite data format (or any data format other than xml).

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.95, NixOS, 18.09.1985.749a3a0d00b (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(<username>): `"nixos-unstable-19.09pre172038.5d3fd3674a6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57445
