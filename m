From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.pre-commit: 1.10.4 -> 1.11.0
Date: Tue, 18 Sep 2018 11:46:18 +0000
Message-ID: <46824.c422361254@nixpkgs.nixlore.dev>
In-Reply-To: <46824@nixpkgs.nixlore.dev>
References: <46824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46824#issuecomment-422361254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46824&attempt_id=a8912dbd-672c-4f0e-85b0-f1da8613fa63)

Attempted: gitAndTools.pre-commit

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lpjgnq8jl3hh329zbfav5fncr6y6avxz-pre_commit-1.11.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lpjgnq8jl3hh329zbfav5fncr6y6avxz-pre_commit-1.11.0/lib  /nix/store/lpjgnq8jl3hh329zbfav5fncr6y6avxz-pre_commit-1.11.0/bin
patching script interpreter paths in /nix/store/lpjgnq8jl3hh329zbfav5fncr6y6avxz-pre_commit-1.11.0
/nix/store/lpjgnq8jl3hh329zbfav5fncr6y6avxz-pre_commit-1.11.0/lib/python3.6/site-packages/pre_commit/resources/hook-tmpl: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python"
checking for references to /build in /nix/store/lpjgnq8jl3hh329zbfav5fncr6y6avxz-pre_commit-1.11.0...
wrapping `/nix/store/lpjgnq8jl3hh329zbfav5fncr6y6avxz-pre_commit-1.11.0/bin/pre-commit-validate-config'...
wrapping `/nix/store/lpjgnq8jl3hh329zbfav5fncr6y6avxz-pre_commit-1.11.0/bin/pre-commit'...
wrapping `/nix/store/lpjgnq8jl3hh329zbfav5fncr6y6avxz-pre_commit-1.11.0/bin/pre-commit-validate-manifest'...
/nix/store/lpjgnq8jl3hh329zbfav5fncr6y6avxz-pre_commit-1.11.0
```
