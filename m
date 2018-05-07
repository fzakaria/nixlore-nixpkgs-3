From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: fix tests on aarch64
Date: Mon, 07 May 2018 20:59:20 +0000
Message-ID: <40143.c387204635@nixpkgs.nixlore.dev>
In-Reply-To: <40143@nixpkgs.nixlore.dev>
References: <40143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40143#issuecomment-387204635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40143&attempt_id=efd9063b-ca1e-4818-9dcc-b6b2fed2ab62)

Attempted: sit

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0qhnmsxxkc3w43zswg3pi2dyvgkq1ba2-sit-0.3.2
shrinking /nix/store/0qhnmsxxkc3w43zswg3pi2dyvgkq1ba2-sit-0.3.2/bin/sit-web
shrinking /nix/store/0qhnmsxxkc3w43zswg3pi2dyvgkq1ba2-sit-0.3.2/bin/sit
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0qhnmsxxkc3w43zswg3pi2dyvgkq1ba2-sit-0.3.2/bin
patching script interpreter paths in /nix/store/0qhnmsxxkc3w43zswg3pi2dyvgkq1ba2-sit-0.3.2
checking for references to /build in /nix/store/0qhnmsxxkc3w43zswg3pi2dyvgkq1ba2-sit-0.3.2...
/nix/store/0qhnmsxxkc3w43zswg3pi2dyvgkq1ba2-sit-0.3.2
```
