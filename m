From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: golly: not drawing center area
Date: Wed, 22 Mar 2017 12:00:55 +0000
Message-ID: <24204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24204
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can run golly just fine, it seems to compute, but it doesn't draw the playing field (center area) at all.


### Steps to reproduce
1. `nix-shell -p golly --run golly`
2. center area not redrawn


## Technical details

* System: 17.09pre-git
* Nix version: 1.11.7
* Nixpkgs version: 17.09pre102667.2839b10

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24204
