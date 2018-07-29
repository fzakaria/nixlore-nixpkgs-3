From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpk: adopt error recovery patch
Date: Sun, 29 Jul 2018 16:46:16 +0000
Message-ID: <44201.c408690082@nixpkgs.nixlore.dev>
In-Reply-To: <44201@nixpkgs.nixlore.dev>
References: <44201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44201#issuecomment-408690082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44201&attempt_id=3e812198-c64f-4680-b8ad-9ac75546151e)

Attempted: glpk

Partial log (click to expand)
```
make[1]: Leaving directory '/build/glpk-4.65'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8527p7ncaz6vf9h1i2vyia18292l29bz-glpk-4.65
shrinking /nix/store/8527p7ncaz6vf9h1i2vyia18292l29bz-glpk-4.65/bin/glpsol
shrinking /nix/store/8527p7ncaz6vf9h1i2vyia18292l29bz-glpk-4.65/lib/libglpk.so.40.3.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8527p7ncaz6vf9h1i2vyia18292l29bz-glpk-4.65/lib  /nix/store/8527p7ncaz6vf9h1i2vyia18292l29bz-glpk-4.65/bin
patching script interpreter paths in /nix/store/8527p7ncaz6vf9h1i2vyia18292l29bz-glpk-4.65
checking for references to /build in /nix/store/8527p7ncaz6vf9h1i2vyia18292l29bz-glpk-4.65...
/nix/store/8527p7ncaz6vf9h1i2vyia18292l29bz-glpk-4.65
```
