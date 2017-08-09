From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: polkit: links to patches are broken
Date: Wed, 09 Aug 2017 19:10:09 +0000
Message-ID: <28084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28084
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Although polkit can be built from the nixpkgs binary cache, building it from scratch produces 404s when trying to fetch the patches.

### Steps to reproduce

```
git clone https://github.com/NixOS/nixpkgs-channels
cd nixpkgs-channels
git checkout nixpkgs-unstable
nix-build polkit --option use-binary-caches false
```

## Technical details

* System: n/a
* Nix version: n/a
* Nixpkgs version: 17.09pre-git
* Sandboxing enabled: n/a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28084
