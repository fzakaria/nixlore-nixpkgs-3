From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.8.3 -> 1.8.4, drop included patch \o/
Date: Fri, 26 Oct 2018 18:55:08 +0000
Message-ID: <49177.c433509665@nixpkgs.nixlore.dev>
In-Reply-To: <49177@nixpkgs.nixlore.dev>
References: <49177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49177#issuecomment-433509665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49177&attempt_id=a36de454-390b-437f-af01-5322a9dbfe4c)

Attempted: libgcrypt

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rbp2sd02pxg5qa36724zyjg5n6vfg3gw-libgcrypt-1.8.4-dev/bin
patching script interpreter paths in /nix/store/rbp2sd02pxg5qa36724zyjg5n6vfg3gw-libgcrypt-1.8.4-dev
/nix/store/rbp2sd02pxg5qa36724zyjg5n6vfg3gw-libgcrypt-1.8.4-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rbp2sd02pxg5qa36724zyjg5n6vfg3gw-libgcrypt-1.8.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/7fps6qsz0338m5rgy9axwr6s11j0n399-libgcrypt-1.8.4-info
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7fps6qsz0338m5rgy9axwr6s11j0n399-libgcrypt-1.8.4-info
checking for references to /build in /nix/store/7fps6qsz0338m5rgy9axwr6s11j0n399-libgcrypt-1.8.4-info...
/nix/store/w3kaircmfq2afwd7qwvp8qn5dqr74isk-libgcrypt-1.8.4
```
