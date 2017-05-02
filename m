From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Digikam has no export plugins available
Date: Tue, 02 May 2017 02:39:23 +0000
Message-ID: <25424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25424
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Digikam normally has an assortment of export plugins that can be used to export tags/albums/individual images in a variety of ways, e.g. to a local directory, to HTML, to online services like imgur or google drive. In NixOS, none of these are available.

### Steps to reproduce
- Install and run digikam (either using systemPackages or nix-shell)
- Note that `Export` menu doesn't work
- Note that right-clicking a tag and selecting `Export` displays `no export plugins available`


## Technical details

* System: 17.09pre106230.e89343dc08 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: 17.09pre106299.7f3b857d0d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25424
