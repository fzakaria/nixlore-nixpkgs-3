From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No ipfs repo found after nixos-rebuild
Date: Sat, 13 May 2017 10:45:51 +0000
Message-ID: <25759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25759
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After updating to the latest unstable channel, the `ipfs` service does not find the repository in `/var/lib/ipfs` anymore.

### Steps to reproduce

I'm not sure, maybe updating is enough...

## Technical details

* System: 17.09pre107265.0afb6d789c (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre107265.0afb6d789c"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25759
