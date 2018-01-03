From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arbtt doesn't build on unstable
Date: Wed, 03 Jan 2018 02:12:25 +0000
Message-ID: <33363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33363
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
arbtt package doesn't build with `Encountered missing dependencies: time >=1.1 && <1.8`, and time's version is 1.8.3. It seems pretty obvious to fix, but I don't know anything about haskell and I'm not familiar with the structure of hackage-packages.nix to create anithing other than a dirty fix.

### Steps to reproduce
`nix-env -iA nixos.haskellPackages.arbtt` or enable the service on  310ad43 or nixpkgs-unstable.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33363
