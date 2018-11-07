From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lark-parser: 2017-12-18 -> 0.6.5
Date: Wed, 07 Nov 2018 10:11:46 +0000
Message-ID: <49865.c436573293@nixpkgs.nixlore.dev>
In-Reply-To: <49865@nixpkgs.nixlore.dev>
References: <49865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49865#issuecomment-436573293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49865&attempt_id=ffa70eeb-c7f3-450d-a282-c18959505f62)

Attempted: python2.pkgs.lark-parser, python3.pkgs.lark-parser

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/l6b3qjw4982gjspcinzp5z7aa92znb0v-python3.6-lark-parser-0.6.5/lib
patching script interpreter paths in /nix/store/l6b3qjw4982gjspcinzp5z7aa92znb0v-python3.6-lark-parser-0.6.5
Successfully installed lark-parser-0.6.4
/private/tmp/nix-build-python2.7-lark-parser-0.6.5.drv-0/source
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rqc5aiii15i3a8qvxx2ns561gcz4jxv8-python2.7-lark-parser-0.6.5/lib
patching script interpreter paths in /nix/store/rqc5aiii15i3a8qvxx2ns561gcz4jxv8-python2.7-lark-parser-0.6.5
/nix/store/rqc5aiii15i3a8qvxx2ns561gcz4jxv8-python2.7-lark-parser-0.6.5
/nix/store/l6b3qjw4982gjspcinzp5z7aa92znb0v-python3.6-lark-parser-0.6.5
```
