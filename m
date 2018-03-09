From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.13.0 -> 1.14.0
Date: Fri, 09 Mar 2018 16:40:20 +0000
Message-ID: <36486.c371866871@nixpkgs.nixlore.dev>
In-Reply-To: <36486@nixpkgs.nixlore.dev>
References: <36486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36486#issuecomment-371866871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36486&attempt_id=c6cd0802-d0e6-4ba6-80a9-c765303d2472)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/c-ares-1.14.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qnp5f6zj229jj0pp8pn8g36z9smbmnkb-c-ares-1.14.0
shrinking /nix/store/qnp5f6zj229jj0pp8pn8g36z9smbmnkb-c-ares-1.14.0/lib/libcares.so.2.2.0
gzipping man pages under /nix/store/qnp5f6zj229jj0pp8pn8g36z9smbmnkb-c-ares-1.14.0/share/man/
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qnp5f6zj229jj0pp8pn8g36z9smbmnkb-c-ares-1.14.0/lib
patching script interpreter paths in /nix/store/qnp5f6zj229jj0pp8pn8g36z9smbmnkb-c-ares-1.14.0
checking for references to /build in /nix/store/qnp5f6zj229jj0pp8pn8g36z9smbmnkb-c-ares-1.14.0...
/nix/store/qnp5f6zj229jj0pp8pn8g36z9smbmnkb-c-ares-1.14.0
```
