From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srtp: 1.5.4 -> 2.1.0
Date: Tue, 20 Mar 2018 21:03:28 +0000
Message-ID: <37483.c374755832@nixpkgs.nixlore.dev>
In-Reply-To: <37483@nixpkgs.nixlore.dev>
References: <37483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37483#issuecomment-374755832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37483&attempt_id=c5966339-7b71-416a-bd3a-9e254fb6ef30)

Attempted: srtp

Partial log (click to expand)
```
cannot build derivation '/nix/store/x83wlfn7bxw9q4g7m90ba94bf2wv2h9x-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/5mhh4s23f6arc7h0c2mrv5wb7h5qghbv-cctools-binutils-darwin-wrapper.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gdv274pga2k4lgchk9ss7y1apkb0pp55-clang-wrapper-5.0.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/qzgpwd8i0vxnnvg420hh7hdx5dg29yc8-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/861m9vplfr774mmq5z5h1v3zcpnwxdn1-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fxdhnkr3f8sqi9whli5rwg3vp9w4bg1v-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/74kx9njc7galv1j3gad587n7ls8dra4v-openssl-1.0.2n.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hyi8dawqlf475xn5fg8wy047jd5y3013-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hiyq8z3yisrxbb9ikd3sq25g9apxxhbj-libsrtp-2.1.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/hiyq8z3yisrxbb9ikd3sq25g9apxxhbj-libsrtp-2.1.0.drv' failed
```
