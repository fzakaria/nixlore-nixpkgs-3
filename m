From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] release-17.09: update haskell package set to lts-9.21 plus latest versions of stack, cabal2nix, and git-annex
Date: Fri, 02 Mar 2018 17:52:43 +0000
Message-ID: <36204.c369998597@nixpkgs.nixlore.dev>
In-Reply-To: <36204@nixpkgs.nixlore.dev>
References: <36204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36204#issuecomment-369998597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36204&attempt_id=cbe26de4-325b-4199-8ca2-8f83c47024ae)

Partial log (click to expand)
```
cannot build derivation '/nix/store/w93vfb0hqvz88mz0z0vl5zby9bkn0ky0-free-4.12.4.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/s24szyhb5kgm3f5nkc7rly2j8a11myxa-adjunctions-4.3.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/a1djq9pzx3lq89b1dr37dzilvbr1p7s9-http-client-tls-0.3.5.1.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/4bpijks02k42p3qc6695xqlql0zhnrk7-hpack-0.27.0.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/nbqlprjgqm51cck7g9gydccarj88sa23-kan-extensions-5.0.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/2cra6ga6mhzbmic24hn58y8k09x9vjn9-lens-4.15.4.drv': 37 dependencies couldn't be built
cannot build derivation '/nix/store/ni1r2vbw63b8vh5pxrg174hbw2sgdkc8-language-nix-2.1.0.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/i6y4kjsnd1g6immdlwbc26ld7vp0v0xm-distribution-nixpkgs-1.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/g0g4vafwvajz1amq9nxb479agdbh3fzp-cabal2nix-2.8.2.drv': 20 dependencies couldn't be built
error: build of '/nix/store/g0g4vafwvajz1amq9nxb479agdbh3fzp-cabal2nix-2.8.2.drv' failed
```
