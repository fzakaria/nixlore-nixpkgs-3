From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-network-uri: re-enable tests
Date: Tue, 07 Jul 2015 19:07:18 +0000
Message-ID: <8688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8688
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue causing compilation failure seems to have been resolved. With the tests enabled these all run fine for me.

```
nix-build -A haskell.packages.ghc7101.network-uri
nix-build -A haskell.packages.ghc784.network-uri
nix-build -A haskell.packages.ghc763.network-uri
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8688
base-commit: 08ff83eab3ade9c923e36f03bc09d297bbe5e9f3
