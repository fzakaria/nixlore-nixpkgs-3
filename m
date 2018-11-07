From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lark-parser: 2017-12-18 -> 0.6.5
Date: Wed, 07 Nov 2018 10:10:36 +0000
Message-ID: <49865.c436572972@nixpkgs.nixlore.dev>
In-Reply-To: <49865@nixpkgs.nixlore.dev>
References: <49865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49865#issuecomment-436572972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49865&attempt_id=9e0945e9-2ddb-4a0e-9f90-72a6c7e2bd9f)

Attempted: python2.pkgs.lark-parser, python3.pkgs.lark-parser

Partial log (click to expand)
```
checking for references to /build in /nix/store/a0ja516az2m634h3619i8pz7gsf2qbya-python2.7-lark-parser-0.6.5...
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8pfiwsz8fjy07qlr8nnb0gb0wyha1c4g-python3.6-lark-parser-0.6.5
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8pfiwsz8fjy07qlr8nnb0gb0wyha1c4g-python3.6-lark-parser-0.6.5/lib
patching script interpreter paths in /nix/store/8pfiwsz8fjy07qlr8nnb0gb0wyha1c4g-python3.6-lark-parser-0.6.5
checking for references to /build in /nix/store/8pfiwsz8fjy07qlr8nnb0gb0wyha1c4g-python3.6-lark-parser-0.6.5...
/nix/store/a0ja516az2m634h3619i8pz7gsf2qbya-python2.7-lark-parser-0.6.5
/nix/store/8pfiwsz8fjy07qlr8nnb0gb0wyha1c4g-python3.6-lark-parser-0.6.5
```
