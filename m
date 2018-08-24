From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.44.3 -> 1.44.4
Date: Fri, 24 Aug 2018 19:40:36 +0000
Message-ID: <45602.c415862411@nixpkgs.nixlore.dev>
In-Reply-To: <45602@nixpkgs.nixlore.dev>
References: <45602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45602#issuecomment-415862411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45602&attempt_id=4cf1ae5b-7bde-4a5b-8db0-8b8434ff9eb3)

Attempted: e2fsprogs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/inv8y1qh3l2608zm8q8wvrjvg13p1iw2-e2fsprogs-1.44.4-man
gzipping man pages under /nix/store/inv8y1qh3l2608zm8q8wvrjvg13p1iw2-e2fsprogs-1.44.4-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/inv8y1qh3l2608zm8q8wvrjvg13p1iw2-e2fsprogs-1.44.4-man
checking for references to /build in /nix/store/inv8y1qh3l2608zm8q8wvrjvg13p1iw2-e2fsprogs-1.44.4-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/zi7lzigvmy0jw4fm0npphcd465ksrr1a-e2fsprogs-1.44.4-info
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zi7lzigvmy0jw4fm0npphcd465ksrr1a-e2fsprogs-1.44.4-info
checking for references to /build in /nix/store/zi7lzigvmy0jw4fm0npphcd465ksrr1a-e2fsprogs-1.44.4-info...
/nix/store/0vqvl7bpqy0han5rhv4i8w957y5h1f1r-e2fsprogs-1.44.4-bin
```
