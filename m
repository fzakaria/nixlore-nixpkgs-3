From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Wed, 31 Oct 2018 02:24:03 +0000
Message-ID: <48734.c434538318@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-434538318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=ef9f0481-d5bb-4141-956b-306cf134e31a)

Attempted: nghttp2

Partial log (click to expand)
```
cannot build derivation '/nix/store/w382f172wz94k79phwmzq15m9gx75bjl-cctools-binutils-darwin-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/123w0v3b3spgjps0sg6hlmprcr2ak55x-clang-wrapper-5.0.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/xsv0m07hsqqxlyc52r1x22j1iy6kgfh0-stdenv-darwin.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/i74dzwn9h9smpfk1k57c3vlr2dkgmawl-c-ares-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dgpkgdnpri0pil6pb0v8i37wk0dhi2qw-libev-4.24.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vklp37mgw9jgi3b0z9j1g124awfa242g-perl-5.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/f6pan21lmy1kba063b1kbw15fd7szn59-pkg-config-0.29.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p8y35j69gzx7a6kc1k1py0kl580rj2ba-openssl-1.0.2p.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8gljzd54nqrijrxmgwqx7j6gfls6apl5-nghttp2-1.34.0.drv': 5 dependencies couldn't be built
error: build of '/nix/store/8gljzd54nqrijrxmgwqx7j6gfls6apl5-nghttp2-1.34.0.drv' failed
```
