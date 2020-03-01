From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.taffybar: Fix compilation with ghc882
Date: Sun, 01 Mar 2020 13:52:20 +0000
Message-ID: <81436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81436
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I saw your post here: https://discourse.nixos.org/t/call-to-action-for-updating-haskell-packages-after-bump-to-lts-15/6071

and was inspired to try to get taffybar building, but in this case, I actually need to regenerate hackage-packages.nix to actually test if everything is working because some dependencies have changed around, and I need new versions of certain packages.

I watched the video that you linked in there from @peti but I still don't understand what the appropriate way to actually do this is. Can you help?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81436
base-commit: 4f36e9f9a33da034327188ddebc3aecb3633e4d7
