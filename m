From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build murmur_git
Date: Mon, 27 Mar 2017 10:06:54 +0000
Message-ID: <24383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24383
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Murmur_git fails to build, because it's trying to link in zeroc_ice. This happens regardless of whether iceSupport is enabled.

### Steps to reproduce

    $ nix-env -iA nixpkgs.murmur_git

This should give an output resembling [this](https://gist.github.com/teozkr/6b50d3b2819d0dca53f6d2e032e25f0e).

## Technical details

* System: Arch Linux
* Nix version: 1.11.8
* Nixpkgs version: 17.09pre104508.eab3099

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24383
