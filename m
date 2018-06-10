From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Sun, 10 Jun 2018 23:47:17 +0000
Message-ID: <41723.c396091525@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-396091525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41723&attempt_id=132123d9-803e-4dc4-930e-b2502a458084)

Attempted: libblockdev, libbytesize, libndctl, udisks2, volume_key

Partial log (click to expand)
```
checking for references to /build in /nix/store/8l63rq62ngp8ng04gy3q3jcvp1sjl030-udisks-2.7.6-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/fy0drs2pq6n1x7p5gvlfxr2vbmvlrl1l-udisks-2.7.6-dev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fy0drs2pq6n1x7p5gvlfxr2vbmvlrl1l-udisks-2.7.6-dev/lib
patching script interpreter paths in /nix/store/fy0drs2pq6n1x7p5gvlfxr2vbmvlrl1l-udisks-2.7.6-dev
checking for references to /build in /nix/store/fy0drs2pq6n1x7p5gvlfxr2vbmvlrl1l-udisks-2.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/4jaqs7vb4w2dcyqpd2s6skzzzv01dxdq-udisks-2.7.6-devdoc
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4jaqs7vb4w2dcyqpd2s6skzzzv01dxdq-udisks-2.7.6-devdoc
checking for references to /build in /nix/store/4jaqs7vb4w2dcyqpd2s6skzzzv01dxdq-udisks-2.7.6-devdoc...
```
