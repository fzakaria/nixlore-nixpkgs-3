From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `aumix` fails to evaluate
Date: Sat, 11 Feb 2017 12:53:57 +0000
Message-ID: <22663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22663
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
[nix-shell:~]$ nix-env -i aumix
error: attribute ‘features’ missing, at /home/deepfire/src/nixpkgs/pkgs/os-specific/linux/phc-intel/default.nix:7:9
```
## Technical details

* System: NixOS `master`, as of Feb 10 2017
* Nix version: `1.11.6`
* Nixpkgs version: `17.03.git.ca8fb930b1`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22663
