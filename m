From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: split outputs and run tests
Date: Fri, 27 Jul 2018 21:16:13 +0000
Message-ID: <44166.c408540850@nixpkgs.nixlore.dev>
In-Reply-To: <44166@nixpkgs.nixlore.dev>
References: <44166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44166#issuecomment-408540850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44166&attempt_id=03320f55-1105-460e-ae69-29cc113daa80)

Attempted: jq

Partial log (click to expand)
```
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1bnxig68xjp0xx5fv5v30789bvb86gqy-jq-1.5-lib/lib
patching script interpreter paths in /nix/store/1bnxig68xjp0xx5fv5v30789bvb86gqy-jq-1.5-lib
checking for references to /build in /nix/store/1bnxig68xjp0xx5fv5v30789bvb86gqy-jq-1.5-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/dm6y49ffnd55gfc4l2kqyj1wvzxhb421-jq-1.5
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dm6y49ffnd55gfc4l2kqyj1wvzxhb421-jq-1.5
checking for references to /build in /nix/store/dm6y49ffnd55gfc4l2kqyj1wvzxhb421-jq-1.5...
running install tests
/nix/store/h746grbp6vl5rw4g1k73miwjya956mhh-jq-1.5-bin
```
