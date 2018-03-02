From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.70 -> 1.00.80
Date: Fri, 02 Mar 2018 03:45:57 +0000
Message-ID: <35712.c369811603@nixpkgs.nixlore.dev>
In-Reply-To: <35712@nixpkgs.nixlore.dev>
References: <35712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35712#issuecomment-369811603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35712&attempt_id=6616ead6-a35a-4e59-8a20-b5c679e18b74)

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash EXTENSION_DIR=\$\(out\)/lib/php/extensions
Installing shared extensions:     /nix/store/r7scyhm3zm6k6f2fg4lqykrqg5a0q476-php-couchbase-2.3.4/lib/php/extensions/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r7scyhm3zm6k6f2fg4lqykrqg5a0q476-php-couchbase-2.3.4
shrinking /nix/store/r7scyhm3zm6k6f2fg4lqykrqg5a0q476-php-couchbase-2.3.4/lib/php/extensions/couchbase.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r7scyhm3zm6k6f2fg4lqykrqg5a0q476-php-couchbase-2.3.4/lib 
patching script interpreter paths in /nix/store/r7scyhm3zm6k6f2fg4lqykrqg5a0q476-php-couchbase-2.3.4
checking for references to /tmp/nix-build-php-couchbase-2.3.4.drv-0 in /nix/store/r7scyhm3zm6k6f2fg4lqykrqg5a0q476-php-couchbase-2.3.4...
error: build of ‘/nix/store/vk6866k0dksykm2l4f2ndi3i5fnbw1jm-lisp-pgloader-v3.4.1.drv’ failed
```
