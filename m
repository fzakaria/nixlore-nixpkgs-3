From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.8.1 -> 1.8.2
Date: Wed, 11 Jul 2018 21:28:55 +0000
Message-ID: <43342.c404315877@nixpkgs.nixlore.dev>
In-Reply-To: <43342@nixpkgs.nixlore.dev>
References: <43342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43342#issuecomment-404315877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43342&attempt_id=4615725a-3f39-4ddb-963e-a12d367f4a26)

Attempted: harfbuzz

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nh3yg7xmkxw93kslwrf8q9aaf2phgsyc-harfbuzz-1.8.2-dev
shrinking /nix/store/nh3yg7xmkxw93kslwrf8q9aaf2phgsyc-harfbuzz-1.8.2-dev/bin/hb-ot-shape-closure
shrinking /nix/store/nh3yg7xmkxw93kslwrf8q9aaf2phgsyc-harfbuzz-1.8.2-dev/bin/hb-subset
shrinking /nix/store/nh3yg7xmkxw93kslwrf8q9aaf2phgsyc-harfbuzz-1.8.2-dev/bin/hb-shape
shrinking /nix/store/nh3yg7xmkxw93kslwrf8q9aaf2phgsyc-harfbuzz-1.8.2-dev/bin/hb-view
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nh3yg7xmkxw93kslwrf8q9aaf2phgsyc-harfbuzz-1.8.2-dev/lib  /nix/store/nh3yg7xmkxw93kslwrf8q9aaf2phgsyc-harfbuzz-1.8.2-dev/bin
patching script interpreter paths in /nix/store/nh3yg7xmkxw93kslwrf8q9aaf2phgsyc-harfbuzz-1.8.2-dev
checking for references to /build in /nix/store/nh3yg7xmkxw93kslwrf8q9aaf2phgsyc-harfbuzz-1.8.2-dev...
/nix/store/mhfpsyw16740vxz4pwpr5mypxwrhn2c4-harfbuzz-1.8.2
```
