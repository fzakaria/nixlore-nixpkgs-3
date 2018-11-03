From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yices: 2.6.0 -> 2.6.1
Date: Sat, 03 Nov 2018 11:07:20 +0000
Message-ID: <49660.c435579348@nixpkgs.nixlore.dev>
In-Reply-To: <49660@nixpkgs.nixlore.dev>
References: <49660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49660#issuecomment-435579348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49660&attempt_id=50f66d68-ba44-42d9-a18e-ce49d00905f2)

Attempted: yices

Partial log (click to expand)
```
shrinking /nix/store/8qsh8hy8gxaz4w9p26r20kdvsf4yyh97-yices-2.6.1/lib/libyices.so.2.6.1
shrinking /nix/store/8qsh8hy8gxaz4w9p26r20kdvsf4yyh97-yices-2.6.1/bin/yices-smt2
shrinking /nix/store/8qsh8hy8gxaz4w9p26r20kdvsf4yyh97-yices-2.6.1/bin/yices-smt
shrinking /nix/store/8qsh8hy8gxaz4w9p26r20kdvsf4yyh97-yices-2.6.1/bin/yices-sat
shrinking /nix/store/8qsh8hy8gxaz4w9p26r20kdvsf4yyh97-yices-2.6.1/bin/yices
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qsh8hy8gxaz4w9p26r20kdvsf4yyh97-yices-2.6.1/lib  /nix/store/8qsh8hy8gxaz4w9p26r20kdvsf4yyh97-yices-2.6.1/bin
patching script interpreter paths in /nix/store/8qsh8hy8gxaz4w9p26r20kdvsf4yyh97-yices-2.6.1
checking for references to /build in /nix/store/8qsh8hy8gxaz4w9p26r20kdvsf4yyh97-yices-2.6.1...
/nix/store/8qsh8hy8gxaz4w9p26r20kdvsf4yyh97-yices-2.6.1
```
