From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update default Haskell compiler to GHC 7.8.3 (and other stuff)
Date: Sat, 12 Jul 2014 09:25:26 +0000
Message-ID: <3232.c48806727@nixpkgs.nixlore.dev>
In-Reply-To: <3232@nixpkgs.nixlore.dev>
References: <3232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3232#issuecomment-48806727
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hermes:~/Products $ nix-shell ~/src/nixpkgs/ -A pkgs.haskellPackages.ghcPlain

[nix-shell:~/Products]$ unpackPhase
unpacking source archive /nix/store/gdqga4z8nwkg1p053b3a7jams2x5wgmq-ghc-7.8.3-src.tar.xz
source root is ghc-7.8.2
```
