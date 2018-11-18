From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: staging-next: not allowed to refer to the following paths
Date: Sun, 18 Nov 2018 09:46:49 +0000
Message-ID: <50570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50570
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've seen this now with multiple builds on `staging-next`.

### Steps to reproduce

ghc: https://github.com/NixOS/nixpkgs/issues/50569
inkscape: https://hydra.nixos.org/build/84085629



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50570
