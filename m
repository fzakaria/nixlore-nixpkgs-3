From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: 2.5.11 -> 2.5.15
Date: Mon, 26 Feb 2018 23:45:09 +0000
Message-ID: <35663.c368692253@nixpkgs.nixlore.dev>
In-Reply-To: <35663@nixpkgs.nixlore.dev>
References: <35663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35663#issuecomment-368692253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35663&attempt_id=c864c41a-ef59-429b-83ce-aa0e6d7a4173)

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-gphoto2-2.5.15.drv-0/gphoto2-2.5.15'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gphoto2-2.5.15.drv-0/gphoto2-2.5.15'
make[1]: Leaving directory '/private/tmp/nix-build-gphoto2-2.5.15.drv-0/gphoto2-2.5.15'
post-installation fixup
gzipping man pages under /nix/store/7148j4dscjv5l3byjbgz7zlbp5jgbzn7-gphoto2-2.5.15/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7148j4dscjv5l3byjbgz7zlbp5jgbzn7-gphoto2-2.5.15/bin
patching script interpreter paths in /nix/store/7148j4dscjv5l3byjbgz7zlbp5jgbzn7-gphoto2-2.5.15
```
