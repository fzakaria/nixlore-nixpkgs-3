From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: fix clang build
Date: Sat, 29 Sep 2018 21:49:32 +0000
Message-ID: <47541.c425677746@nixpkgs.nixlore.dev>
In-Reply-To: <47541@nixpkgs.nixlore.dev>
References: <47541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47541#issuecomment-425677746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47541&attempt_id=ca842781-1697-44f1-b152-345809735db8)

Attempted: mosh

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-mosh-1.3.2.drv-0/mosh-1.3.2'
make[2]: Leaving directory '/private/tmp/nix-build-mosh-1.3.2.drv-0/mosh-1.3.2'
make[1]: Leaving directory '/private/tmp/nix-build-mosh-1.3.2.drv-0/mosh-1.3.2'
post-installation fixup
gzipping man pages under /nix/store/mxvif3kz12733dkqk0zd6x3rz0zx3d0x-mosh-1.3.2/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mxvif3kz12733dkqk0zd6x3rz0zx3d0x-mosh-1.3.2/bin
patching script interpreter paths in /nix/store/mxvif3kz12733dkqk0zd6x3rz0zx3d0x-mosh-1.3.2
/nix/store/mxvif3kz12733dkqk0zd6x3rz0zx3d0x-mosh-1.3.2/bin/.mosh-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/4v9w2v08amyi4x8jrmygwa44yg5yyn76-perl-5.28.0/bin/perl"
/nix/store/mxvif3kz12733dkqk0zd6x3rz0zx3d0x-mosh-1.3.2
```
