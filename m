From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.2.20 -> 0.3.0
Date: Thu, 24 May 2018 21:21:46 +0000
Message-ID: <41054.c391867312@nixpkgs.nixlore.dev>
In-Reply-To: <41054@nixpkgs.nixlore.dev>
References: <41054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41054#issuecomment-391867312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41054&attempt_id=c6e5a3f1-28cc-4834-9566-e457d00ad54c)

Attempted: openblas

Partial log (click to expand)
```
Install OK!
make[1]: Leaving directory '/build/OpenBLAS-0.3.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d06hvsgk52dlnixar2qym349s5afsnri-openblas-0.3.0
shrinking /nix/store/d06hvsgk52dlnixar2qym349s5afsnri-openblas-0.3.0/lib/libopenblas_armv8p-r0.3.0.dev.so
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d06hvsgk52dlnixar2qym349s5afsnri-openblas-0.3.0/lib  /nix/store/d06hvsgk52dlnixar2qym349s5afsnri-openblas-0.3.0/bin
patching script interpreter paths in /nix/store/d06hvsgk52dlnixar2qym349s5afsnri-openblas-0.3.0
checking for references to /build in /nix/store/d06hvsgk52dlnixar2qym349s5afsnri-openblas-0.3.0...
/nix/store/d06hvsgk52dlnixar2qym349s5afsnri-openblas-0.3.0
```
