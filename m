From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-mod --help doesn't work
Date: Mon, 02 Feb 2015 16:26:32 +0000
Message-ID: <6104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6104
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/bin]$ ghc-mod --help
.ghc-mod-wrapped: Parsing command line options failed: unrecognized option `--help'

[nix-shell:~/bin]$ nix-env -qaP | grep ghc-mod
...
nixpkgs.haskellPackages.ghcMod                      haskell-ghc-mod-ghc7.8.3-5.2.1.1-shared
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6104
