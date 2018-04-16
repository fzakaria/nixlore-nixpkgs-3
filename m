From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add userdb support to PAM
Date: Mon, 16 Apr 2018 13:28:48 +0000
Message-ID: <39006.c381599264@nixpkgs.nixlore.dev>
In-Reply-To: <39006@nixpkgs.nixlore.dev>
References: <39006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39006#issuecomment-381599264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39006&attempt_id=9779bdcd-8bd5-48f8-b5ef-195ca56041cc)

Attempted: db, pam

Partial log (click to expand)
```
cannot build derivation '/nix/store/89likzgaja4r5b1jjjdr3dhbkxnmy7wh-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dz4pd04p9ipfr38wyzqaixhm653f4i29-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/a5yrrjpd8yzr0bcvzch1dlx2l7b32j4n-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/c23wkzdvm2r8k0i9vgn8ch52s65sq21s-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/193n3f755jds4p2607y9qwz585rzl8za-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/b5lbmb3f8zhsp91rab91zv6ng87psf96-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/xb7mx4rfqxd91s6mlzw1cq4zrl6jpdqi-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/33jczbcsw8vkx5hj24qd28sl7z1zag5v-db-5.3.28.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bv3yy21pgy2yyav5s575vf52wxak46hy-openpam-20170430.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/33jczbcsw8vkx5hj24qd28sl7z1zag5v-db-5.3.28.drv', '/nix/store/bv3yy21pgy2yyav5s575vf52wxak46hy-openpam-20170430.drv' failed
```
