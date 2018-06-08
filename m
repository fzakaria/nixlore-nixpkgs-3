From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [WIP/RFC] make-derivation: default name if pname and version are both set
Date: Fri, 08 Jun 2018 14:16:05 +0000
Message-ID: <41627.c395774618@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627#issuecomment-395774618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41627&attempt_id=adc39fd2-e9b1-4f21-99a6-a4472de0ff74)

Attempted: ibus

Partial log (click to expand)
```
   Compiling rls-span v0.4.0
   Compiling rls-data v0.15.0
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_errors)
   Compiling backtrace v0.3.5
building of '/nix/store/kp3saf9dwqpf3pna959fvacv3f428lax-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/gma90vw0ym5d85k8my6r7k5k1g9600x9-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mnk1w6513fp3l0pxkcp1fci7nck96kd9-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xkxygk167rq52xdgxqlrligsjpw0rrfv-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8cb2gdbazbwa6a0spqc0i7n6p9d69wnp-ibus-1.5.17.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8cb2gdbazbwa6a0spqc0i7n6p9d69wnp-ibus-1.5.17.drv' failed
```
