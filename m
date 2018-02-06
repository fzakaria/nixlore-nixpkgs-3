From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Could Hydra build haskell packages for the latest compiler on release branches?
Date: Tue, 06 Feb 2018 14:25:02 +0000
Message-ID: <34666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34666
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, a quick question:

A lot of people seem to use `ghc822` on `release-17.09`, but Hydra doesn't build that because on that branch the default Haskell compiler is still ghc 8.0 (`haskellPackages = haskell.packages.ghc802.override` in `all-packages.nix`).

Would it be possible for Hydra to build `ghc822` in addition -- or in general, could Hydra build for us not only the ghc at the NixOS release was released with, but the "latest" stable ghc in addition?

Or would this be too much building effort?

Thanks!

CC @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34666
