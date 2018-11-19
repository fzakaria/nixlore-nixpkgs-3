From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.174 -> 0.175
Date: Mon, 19 Nov 2018 22:39:25 +0000
Message-ID: <50797.c440068084@nixpkgs.nixlore.dev>
In-Reply-To: <50797@nixpkgs.nixlore.dev>
References: <50797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50797#issuecomment-440068084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50797&attempt_id=abe0f27f-d88b-4a2a-b52b-8f9d611fced9)

Attempted: elfutils

Partial log (click to expand)
```
shrinking /nix/store/k3zrm3clibsrmqiz0dy40fwii86qw369-elfutils-0.175/lib/elfutils/libebl_alpha-0.175.so
shrinking /nix/store/k3zrm3clibsrmqiz0dy40fwii86qw369-elfutils-0.175/lib/elfutils/libebl_aarch64-0.175.so
shrinking /nix/store/k3zrm3clibsrmqiz0dy40fwii86qw369-elfutils-0.175/lib/elfutils/libebl_ia64-0.175.so
shrinking /nix/store/k3zrm3clibsrmqiz0dy40fwii86qw369-elfutils-0.175/lib/libasm-0.175.so
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k3zrm3clibsrmqiz0dy40fwii86qw369-elfutils-0.175/lib  /nix/store/k3zrm3clibsrmqiz0dy40fwii86qw369-elfutils-0.175/bin
patching script interpreter paths in /nix/store/k3zrm3clibsrmqiz0dy40fwii86qw369-elfutils-0.175
/nix/store/k3zrm3clibsrmqiz0dy40fwii86qw369-elfutils-0.175/bin/eu-make-debug-archive: interpreter directive changed from "/bin/sh" to "/nix/store/qnp0bgn3icxrwcnnhz4pcjynxbcnxfv9-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/k3zrm3clibsrmqiz0dy40fwii86qw369-elfutils-0.175...
/nix/store/k3zrm3clibsrmqiz0dy40fwii86qw369-elfutils-0.175
```
