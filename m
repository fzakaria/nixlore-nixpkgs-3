From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctools, apple libiconv: Apple clean up for iOS cross
Date: Wed, 02 May 2018 03:59:37 +0000
Message-ID: <39844.c385858241@nixpkgs.nixlore.dev>
In-Reply-To: <39844@nixpkgs.nixlore.dev>
References: <39844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39844#issuecomment-385858241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39844&attempt_id=3d263c25-5c99-4a98-8f7a-4f65df101a09)

Attempted: darwin.libiconv

Partial log (click to expand)
```
cannot build derivation '/nix/store/zf9pr8j9g87qzhzhbn12yh2y5avfyc8j-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/zk9xzsbimandp2r4w3z9mll2g5mvfk6z-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vs7z45i0ja7jbrhf2nbsziz72xnjymr6-cctools-binutils-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/11a2yrxky8dd4kslp0qpjn33zdngj80l-gnutar-1.30.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zk47kilrj5dgwlajhpcbi21kskj787y6-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/h5qvzkwixy89cvc1wxa1wmy8mhc68a8a-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/chcxwrxdgfdh730qmp6j9arbwb42njmn-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/achp0ml4qi1dzph5j1k1f3wakq7dqk1g-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/pbp1iqlpdx1pw103xxz8ds8vb5k8sd1f-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pbp1iqlpdx1pw103xxz8ds8vb5k8sd1f-libiconv-osx-10.11.6.drv' failed
```
