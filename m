From: "wagnerf42" <wagnerf42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brlaser drivers not appearing
Date: Thu, 25 Oct 2018 05:52:43 +0000
Message-ID: <49092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49092
X-GitHub-Login: wagnerf42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

brlaser drivers don't appear in cups driver list on localhost:631

### Steps to reproduce

I have the following in my nix config file: 
services.printing.drivers = [
  pkgs.brlaser
];

adding a printer on cups web interface I don't find any brother driver.

If I go to:
/nix/store/mkx64r0yia66jj0ahmfcvfly81g35zjw-brlaser-4
it contains a strange '$out' directory

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(wagnerf): `""`
 - channels(root): `"nixos-18.09.932.09195057114"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49092
