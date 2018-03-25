From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udisks2: 2.1.6 -> 2.1.8, extend workaround to include musl
Date: Sun, 25 Mar 2018 23:29:41 +0000
Message-ID: <37810.c376012623@nixpkgs.nixlore.dev>
In-Reply-To: <37810@nixpkgs.nixlore.dev>
References: <37810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37810#issuecomment-376012623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37810&attempt_id=5c0de504-ffea-4c64-bb8a-54472268c629)

Attempted: udisks, udisks2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qmh62k80swlmccfr24plkp7a58g3x03l-udisks-2.1.8-man
gzipping man pages under /nix/store/qmh62k80swlmccfr24plkp7a58g3x03l-udisks-2.1.8-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qmh62k80swlmccfr24plkp7a58g3x03l-udisks-2.1.8-man
checking for references to /build in /nix/store/qmh62k80swlmccfr24plkp7a58g3x03l-udisks-2.1.8-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/lwmw080bkrr7b3cldz3r43h83ndrj1x6-udisks-2.1.8-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwmw080bkrr7b3cldz3r43h83ndrj1x6-udisks-2.1.8-dev/lib
patching script interpreter paths in /nix/store/lwmw080bkrr7b3cldz3r43h83ndrj1x6-udisks-2.1.8-dev
checking for references to /build in /nix/store/lwmw080bkrr7b3cldz3r43h83ndrj1x6-udisks-2.1.8-dev...
```
