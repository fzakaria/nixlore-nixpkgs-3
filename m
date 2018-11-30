From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Fri, 30 Nov 2018 01:29:16 +0000
Message-ID: <48803.c443057471@nixpkgs.nixlore.dev>
In-Reply-To: <48803@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#issuecomment-443057471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48803&attempt_id=6d6312bd-eeab-41a8-9303-33fd14694f95)

Attempted: pkgsStatic.hello

Partial log (click to expand)
```
 /nix/store/4x6vya3rgw5yf98icfy1plhyjnchzj6k-coreutils-8.30/bin/mkdir -p '/nix/store/2fa0fyhm2x5vghdpyrh02b1jd9m32jpw-hello-2.10/share/man/man1'
 /nix/store/4x6vya3rgw5yf98icfy1plhyjnchzj6k-coreutils-8.30/bin/install -c -m 644 hello.1 '/nix/store/2fa0fyhm2x5vghdpyrh02b1jd9m32jpw-hello-2.10/share/man/man1'
make[3]: Leaving directory '/private/tmp/nix-build-hello-2.10.drv-0/hello-2.10'
make[2]: Leaving directory '/private/tmp/nix-build-hello-2.10.drv-0/hello-2.10'
make[1]: Leaving directory '/private/tmp/nix-build-hello-2.10.drv-0/hello-2.10'
post-installation fixup
gzipping man pages under /nix/store/2fa0fyhm2x5vghdpyrh02b1jd9m32jpw-hello-2.10/share/man/
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2fa0fyhm2x5vghdpyrh02b1jd9m32jpw-hello-2.10/bin
patching script interpreter paths in /nix/store/2fa0fyhm2x5vghdpyrh02b1jd9m32jpw-hello-2.10
```
