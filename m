From: "mbucc" <mbucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot build inkscape on osx
Date: Mon, 30 May 2016 02:15:12 +0000
Message-ID: <15768.c222399045@nixpkgs.nixlore.dev>
In-Reply-To: <15768@nixpkgs.nixlore.dev>
References: <15768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15768#issuecomment-222399045
X-GitHub-Login: mbucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress, but libman.la won't link.

```
  CCLD     libman.la
Undefined symbols for architecture x86_64:
  "_program_name", referenced from:
      _error in libgnu.a(error.o)
      _error_at_line in libgnu.a(error.o)
ld: symbol(s) not found for architecture x86_64
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
Makefile:1526: recipe for target 'libman.la' failed
make[2]: *** [libman.la] Error 1
make[2]: Leaving directory '/private/var/folders/cy/4988f14n4r35fp39wrt1pfq80000gn/T/nix-build-man-db-2.7.5.drv-0/man-db-2.7.5/lib'
Makefile:1521: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/cy/4988f14n4r35fp39wrt1pfq80000gn/T/nix-build-man-db-2.7.5.drv-0/man-db-2.7.5'
Makefile:1449: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/i5xrpqpvc71w5cj1nazi20clv78wv5qr-man-db-2.7.5.drv’ failed with exit code 2
building path(s) ‘/nix/store/8mk7wpiis4y9dicxdcgd0dcl1iihj7ma-openexr-2.2.0’, ‘/nix/store/plnhv7n1qv10qc49nyn3j5kf6caxhp05-openexr-2.2.0-doc’
cannot build derivation ‘/nix/store/4zf5amwgg7ajplicbihmsr89s99hblip-w3m-0.5.3-2015-12-20.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/bipny8ii8i8yd8qap5013nzj406mf579-xmlto-0.0.26.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/9q0922rh6w2l8s86af5przsy9mpwd2w3-giflib-5.1.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/5krnvl1ksrn17ccv6vq0kzg8ma657dz3-libwebp-0.4.3.drv’: 1 dependencies couldn't be built
killing process 82305
cannot build derivation ‘/nix/store/7yaih8szq9j7ylm3ngj6nc4dbdhsfksf-imagemagick-6.9.3-9.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/lqr1gpmr31gq52nrd0f89f7d8h3aciwz-openjpeg-2.1.0-dev’, ‘/nix/store/xkqqp8sp3s8pa5xm291jka6sjb0bda5h-openjpeg-2.1.0’
killing process 82307
cannot build derivation ‘/nix/store/4gffvfamx95rdb1cn001rx4ry75ksplr-inkscape-0.91.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/4gffvfamx95rdb1cn001rx4ry75ksplr-inkscape-0.91.drv’ failed
```
