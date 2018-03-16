From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gucharmap: 10.0.3 -> 10.0.4
Date: Fri, 16 Mar 2018 21:57:22 +0000
Message-ID: <37197.c373855968@nixpkgs.nixlore.dev>
In-Reply-To: <37197@nixpkgs.nixlore.dev>
References: <37197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37197#issuecomment-373855968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37197&attempt_id=935edbf6-b1e4-4fcd-a901-6645aa07e61e)

Attempted: gucharmap

Partial log (click to expand)
```
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/46dabb3yhvbzls28k7qhwvlxsm59sw04-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ghb2lx3ij1jyj0aa4v097pcxpyrrkk7p-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pgakdnigpgzc4cfjvx9pfpalcbli5dm0-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pd5ihykb00pgxm3gn5mv0vb2s03brdap-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l3bpnahpmmya2lghx5wxpgyak88vsy03-gnome-themes-standard-3.22.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/135a1594c11ryp5hs6q9r6m76ygvblja-gucharmap-10.0.4.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/135a1594c11ryp5hs6q9r6m76ygvblja-gucharmap-10.0.4.drv' failed
```
