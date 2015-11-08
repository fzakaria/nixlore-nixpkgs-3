From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build ghci-ng
Date: Sun, 08 Nov 2015 19:37:34 +0000
Message-ID: <10897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10897
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't build [ghci-ng](https://github.com/chrisdone/ghci-ng/issues/23)

```
Preprocessing executable 'ghci-ng' for ghci-ng-7.6.3.5...

ghc/Main.hs:43:8:
    Could not find module ‘StaticFlagParser’
```

Have try to build with current `ghc 7.10.2` and with `ghc763`. The same error.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L1275

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10897
