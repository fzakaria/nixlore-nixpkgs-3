From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: init at unstable-2018-02-02
Date: Mon, 12 Feb 2018 03:29:10 +0000
Message-ID: <34830.c364821197@nixpkgs.nixlore.dev>
In-Reply-To: <34830@nixpkgs.nixlore.dev>
References: <34830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34830#issuecomment-364821197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34830&attempt_id=f28f455a-6dac-4734-b82e-002b090f04c9)

Partial log (click to expand)
```
shrinking /nix/store/5h3x3bj03m5fjm2r59m1mi7zawdh7frj-lego-unstable-2018-02-02-bin/bin/lego
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5h3x3bj03m5fjm2r59m1mi7zawdh7frj-lego-unstable-2018-02-02-bin/bin
patching script interpreter paths in /nix/store/5h3x3bj03m5fjm2r59m1mi7zawdh7frj-lego-unstable-2018-02-02-bin
checking for references to /build in /nix/store/5h3x3bj03m5fjm2r59m1mi7zawdh7frj-lego-unstable-2018-02-02-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/zbwp26016qimvp9df8cbb7baw3k2qcyl-lego-unstable-2018-02-02
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/zbwp26016qimvp9df8cbb7baw3k2qcyl-lego-unstable-2018-02-02
checking for references to /build in /nix/store/zbwp26016qimvp9df8cbb7baw3k2qcyl-lego-unstable-2018-02-02...
/nix/store/5h3x3bj03m5fjm2r59m1mi7zawdh7frj-lego-unstable-2018-02-02-bin
```
