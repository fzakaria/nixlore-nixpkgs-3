From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc7: Removed java as a target language
Date: Thu, 03 May 2018 14:53:35 +0000
Message-ID: <39924.c386323555@nixpkgs.nixlore.dev>
In-Reply-To: <39924@nixpkgs.nixlore.dev>
References: <39924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39924#issuecomment-386323555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39924&attempt_id=71e7583a-11ad-4298-ad95-889d1665fac7)

Attempted: gcc7

Partial log (click to expand)
```
cannot build derivation '/nix/store/bigafakb6jm4mnj2n8rbsghwxifmpxqx-perl-5.24.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dfxsyz4c918c1yaz8wkq7lx70r6k3lnc-which-2.21.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gwh4jlrk38gwn0z7il0sahvbss017kfm-gmp-6.1.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/f8ysrhdpgm4c5pia4sklwmwm1j40z0fy-libelf-0.8.13.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8i9b54pa1823lsf9rms8p7isna95z59r-isl-0.17.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/05nn4j905zvl1cdmfgsszmkza1i3f6zw-mpfr-4.0.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/685wawb90iz32nbfnv3624dkbgymj7i1-libmpc-1.1.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1fpi6hbn3w81lx71zi4bbchljniy966d-gcc-7.3.0.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/h7bk0h9xgklmbgjdljnlw140av4hsf6l-gcc-wrapper-7.3.0.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/h7bk0h9xgklmbgjdljnlw140av4hsf6l-gcc-wrapper-7.3.0.drv' failed
```
