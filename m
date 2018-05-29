From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] remove some format hardenings
Date: Tue, 29 May 2018 07:49:10 +0000
Message-ID: <41192.c392684524@nixpkgs.nixlore.dev>
In-Reply-To: <41192@nixpkgs.nixlore.dev>
References: <41192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41192#issuecomment-392684524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41192&attempt_id=5ea1f11f-3819-4c88-8038-d50bd68cf66b)

Attempted: a52dec, linuxPackages.perf, tinyxml

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.compiler.ghc802, haskell.compiler.ghc842

Partial log (click to expand)
```
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/ff9wqbmjbi4dfbfjxlpnqgpamfh1blhb-a52dec-0.7.4p4
/nix/store/phi6j1ybq9xkbrl64yj48c4acxsng7az-perf-linux-4.14.44
/nix/store/sx89pf3psyxxrn8zdq155ds3aa4jdj20-tinyxml-2.6.2
```
