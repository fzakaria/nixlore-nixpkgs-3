From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-24.3 fails to build on darwin
Date: Fri, 11 Apr 2014 16:51:09 +0000
Message-ID: <2208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2208
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building path(s) `/nix/store/v9q3q0x1ix6p5p28jllcggyp8qp0v0qn-emacs-24.3'
building /nix/store/v9q3q0x1ix6p5p28jllcggyp8qp0v0qn-emacs-24.3
unpacking sources
unpacking source archive /nix/store/l56isarbbsm22q99yyb2ks11jkm2x9mq-emacs-24.3.tar.xz
source root is emacs-24.3
patching sources
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/v9q3q0x1ix6p5p28jllcggyp8qp0v0qn-emacs-24.3 --with-x=no --with-xpm=no --with-jpeg=no --with-png=no --with-gif=no --with-tiff=no 
checking for a BSD-compatible install... /nix/store/4lrli8ng5i54k14id152svvp1kvqsn92-coreutils-8.21/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/4lrli8ng5i54k14id152svvp1kvqsn92-coreutils-8.21/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking build system type... x86_64-apple-darwin13.1.0
checking host system type... x86_64-apple-darwin13.1.0
checking for gcc... no
checking for cc... cc
checking whether the C compiler works... no
configure: error: in `/private/var/folders/d9/7m3349ms1zd9pn01b4m5jtmr0000gn/T/nix-build-emacs-24.3.drv-0/emacs-24.3':
configure: error: C compiler cannot create executables
See `config.log' for more details
builder for `/nix/store/5jc4vhmcl21gm5lsmgqddq60pz923p24-emacs-24.3.drv' failed with exit code 77
cannot build derivation `/nix/store/9b0dipx8a2sqsgpv055dfsirbix76jin-haskell-ghc-mod-ghc7.6.3-4.0.2.drv': 1 dependencies couldn't be built
error: build of `/nix/store/9b0dipx8a2sqsgpv055dfsirbix76jin-haskell-ghc-mod-ghc7.6.3-4.0.2.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2208
