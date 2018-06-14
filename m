From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to override a Haskell package set of a specific compiler version
Date: Thu, 14 Jun 2018 15:34:04 +0000
Message-ID: <42022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42022
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I override a Haskell package in a specific ghc version package set?

I can do

```
haskellPackages = pkgs.haskell.packages.ghc822.override { ... }
```

and it works, but how do I do something like

```
haskell.packages.ghc822 = pkgs.haskell.packages.ghc822.override { ... }
```

?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42022
