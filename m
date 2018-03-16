From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, firefox-bin: 58.0.2 -> 59.0, firefos-esr: 52.6.0esr -> 52.7.0esr [Critical security fixes]
Date: Fri, 16 Mar 2018 19:11:43 +0000
Message-ID: <37040.c373816449@nixpkgs.nixlore.dev>
In-Reply-To: <37040@nixpkgs.nixlore.dev>
References: <37040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37040#issuecomment-373816449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37040&attempt_id=e26e9b99-99cf-476e-a31a-ca9bdde04c85)

Attempted: firefox

Partial log (click to expand)
```
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/46dabb3yhvbzls28k7qhwvlxsm59sw04-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ghb2lx3ij1jyj0aa4v097pcxpyrrkk7p-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pgakdnigpgzc4cfjvx9pfpalcbli5dm0-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pd5ihykb00pgxm3gn5mv0vb2s03brdap-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z45w1s6ryvmgaiw6srzs2g1qpgxa78fs-firefox-unwrapped-59.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jg0y7dg4dydnyk9999slcivwaq0ia8af-firefox-59.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jg0y7dg4dydnyk9999slcivwaq0ia8af-firefox-59.0.drv' failed
```
