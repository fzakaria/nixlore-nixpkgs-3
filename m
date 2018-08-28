From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix w/musl, __GNUC_PREREQ is glibc-ism
Date: Tue, 28 Aug 2018 12:05:05 +0000
Message-ID: <45703.c416559279@nixpkgs.nixlore.dev>
In-Reply-To: <45703@nixpkgs.nixlore.dev>
References: <45703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45703#issuecomment-416559279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45703&attempt_id=0e29b2f0-f7c7-4996-a538-2e894484b802)

Attempted: e2fsprogs

Partial log (click to expand)
```
checking for references to /build in /nix/store/d98jijjcb12kb6najv6ikchqbillp4kz-e2fsprogs-1.44.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/i4dv4crg437zq74ydl83s7amhfbqkjk5-e2fsprogs-1.44.4-man
gzipping man pages under /nix/store/i4dv4crg437zq74ydl83s7amhfbqkjk5-e2fsprogs-1.44.4-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i4dv4crg437zq74ydl83s7amhfbqkjk5-e2fsprogs-1.44.4-man
checking for references to /build in /nix/store/i4dv4crg437zq74ydl83s7amhfbqkjk5-e2fsprogs-1.44.4-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/di0n8lz46vzavvfp8fy7070cjfhwqd0s-e2fsprogs-1.44.4-info
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/di0n8lz46vzavvfp8fy7070cjfhwqd0s-e2fsprogs-1.44.4-info
checking for references to /build in /nix/store/di0n8lz46vzavvfp8fy7070cjfhwqd0s-e2fsprogs-1.44.4-info...
```
