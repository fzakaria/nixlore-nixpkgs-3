From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.21.0 -> 1.23.0
Date: Fri, 24 Aug 2018 09:29:38 +0000
Message-ID: <45562.c415705922@nixpkgs.nixlore.dev>
In-Reply-To: <45562@nixpkgs.nixlore.dev>
References: <45562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45562#issuecomment-415705922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45562&attempt_id=9685b668-62ce-4099-9c2c-517ba4c8206e)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/smldafff8az60hynbjzb0dykn14f8rq4-libuv-1.23.0/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/smldafff8az60hynbjzb0dykn14f8rq4-libuv-1.23.0
shrinking /nix/store/smldafff8az60hynbjzb0dykn14f8rq4-libuv-1.23.0/lib/libuv.so.1.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/smldafff8az60hynbjzb0dykn14f8rq4-libuv-1.23.0/lib
patching script interpreter paths in /nix/store/smldafff8az60hynbjzb0dykn14f8rq4-libuv-1.23.0
checking for references to /build in /nix/store/smldafff8az60hynbjzb0dykn14f8rq4-libuv-1.23.0...
/nix/store/smldafff8az60hynbjzb0dykn14f8rq4-libuv-1.23.0
```
