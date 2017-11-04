From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.hplipWithPlugin: url is no longer correct
Date: Sat, 04 Nov 2017 21:56:41 +0000
Message-ID: <31262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31262
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I noticed that the hash was changing every time I tried to build it.  At first I thought something nefarious was going on but I guess Nix is downloading the webpage that you see if you visit `http://hplipopensource.com/hplip-web/plugin/3.17.9-plugin.run`.

It looks like you can now get the file from sourceforge, but I can't figure out how to get a direct link to the file.

cc @ttuegel because you have worked on this package in the past

### Steps to reproduce

`nix-build '<nixpkgs>' -A pkgs.hplipWithPlugin`

## Technical details

* System: 18.03.git.02a33d2325 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "18.03.git.56a34abf5fM"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31262
