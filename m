From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Tue, 27 Feb 2018 03:37:04 +0000
Message-ID: <35705.c368736624@nixpkgs.nixlore.dev>
In-Reply-To: <35705@nixpkgs.nixlore.dev>
References: <35705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35705#issuecomment-368736624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35705&attempt_id=94331130-6d01-4a5e-9f54-310aea4834eb)

Partial log (click to expand)
```
cannot build derivation '/nix/store/g9z13jqmy8rxrqm7rxb3i7mvyqc8vybq-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w0c465bb429drwm27vv4mpv85jq58yk7-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mn0mrx4jzc133nk90imh5ns941vzjc9w-openssl-1.0.2n.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cbnzdip5r92wwpkgx1fa2md2p8ssxswi-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9zvrlnag5h0cdravg3i04y7m844m13as-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vrq3hj8ng71sbr7k7csm0k7i592iap6c-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/v0krmywqjllw0rqcj3sp5gykzl5zvqp1-curl-7.58.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/1cczhsykc6cyb1gm8mvmbkm2rr1wmv4d-gdbm-1.14.1.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/w6npg4hsmj0lm09vhpjn5z5fsi569ypg-gdbm-1.14.1.drv': 3 dependencies couldn't be built
error: build of '/nix/store/w6npg4hsmj0lm09vhpjn5z5fsi569ypg-gdbm-1.14.1.drv' failed
```
