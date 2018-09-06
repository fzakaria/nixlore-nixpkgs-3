From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, bintools-wrapper: simply symlink man and info outputs
Date: Thu, 06 Sep 2018 17:52:51 +0000
Message-ID: <46115.c419184529@nixpkgs.nixlore.dev>
In-Reply-To: <46115@nixpkgs.nixlore.dev>
References: <46115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46115#issuecomment-419184529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46115&attempt_id=1d4d06ff-4f91-49e3-98b4-a4e09539d9af)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/a7v8s753dn611ami7d413h5kmnbcbgsj-help2man-1.47.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b1z2nd6g9idg23aqkd4hi2gxwlwdbafl-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nj5njcp1za0wqjmhpyqswcfj1vc82zxs-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/r8gd9dm3hraq7dfdsgmy8lc7fsblmj9s-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/d0vllkd0lbpbgvyln94d4x1b5vgd6622-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v3g4z2nlc2ad5cn04gs1b2h5h9d3a5k2-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/vwlv8n6m0ckbfaw21hp3kz9wg7sfn5sb-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/f069pp5gaqdgzrxiws71qzxfylwdwq1m-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/q6xv2lj678rc16qscpk8bzm8y61l0alq-stdenv-linux.drv': 23 dependencies couldn't be built
error: build of '/nix/store/q6xv2lj678rc16qscpk8bzm8y61l0alq-stdenv-linux.drv' failed
```
