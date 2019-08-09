From: "Apropheci" <Apropheci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chez and Haskell packages have no derivations
Date: Fri, 09 Aug 2019 13:13:48 +0000
Message-ID: <66383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66383
X-GitHub-Login: Apropheci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed nixpkgs ontop of my MX Linux install. But when I try to install Chez or any of the Haskell packages (haskellPackages.hoogle), I get an error that it was unable to find any derivations.

I've tried using `nix-env -i chez` as well as `nix-env -qa chez` but it still doesn't find anything.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66383
