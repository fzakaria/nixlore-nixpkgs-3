From: "aljce" <aljce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-zip not found in nix-prefetch-scripts on macos
Date: Mon, 27 Feb 2017 02:07:58 +0000
Message-ID: <23230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23230
X-GitHub-Login: aljce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I install nix-prefetch-scripts on macos nix-prefetch-zip doesnt end up on my path but it does end up in the nix store.


### Steps to reproduce
```bash
nix-env -i nix-prefetch-zip
```
Attempt to run `nix-prefetch-zip`


## Technical details

* System: (macos)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: (17.03pre101919.a1431f3)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23230
