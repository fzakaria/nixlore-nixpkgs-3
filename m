From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prefix haskell packages with "haskell-"
Date: Sat, 26 May 2018 18:25:50 +0000
Message-ID: <41108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41108
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

closes #41029; probably shouldn't be merged unless @peti is okay with it.

This will require a mass rebuild of the haskellPackages, so I targeted staging.

###### Things done

- [x] built `haskellPackages.errors` on NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41108
base-commit: 2760b2446242e7873962e5e6548bee95dfe35aff
