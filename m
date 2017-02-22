From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sway
Date: Wed, 22 Feb 2017 22:29:21 +0000
Message-ID: <23090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23090
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Sway does not include optional dependency of xwayland to enable applications to run in sway, such as firefox, chromium, etc

@jnsaff

### Steps to reproduce
N/A

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.03pre101636.183eeb3 (Gorilla)

* Nix version: (run `nix-env --version`)
1.11.6
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.03pre101636.183eeb3"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23090
