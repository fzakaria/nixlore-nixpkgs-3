From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.23.1 -> 1.23.2
Date: Mon, 22 Oct 2018 21:38:58 +0000
Message-ID: <48820.c431998384@nixpkgs.nixlore.dev>
In-Reply-To: <48820@nixpkgs.nixlore.dev>
References: <48820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48820#issuecomment-431998384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48820&attempt_id=3a2b2894-ae4f-475a-b749-0a5a6063628d)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/54rs9zhpmph7klk78i83k8awddb2wc4x-libuv-1.23.2/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/54rs9zhpmph7klk78i83k8awddb2wc4x-libuv-1.23.2
shrinking /nix/store/54rs9zhpmph7klk78i83k8awddb2wc4x-libuv-1.23.2/lib/libuv.so.1.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/54rs9zhpmph7klk78i83k8awddb2wc4x-libuv-1.23.2/lib
patching script interpreter paths in /nix/store/54rs9zhpmph7klk78i83k8awddb2wc4x-libuv-1.23.2
checking for references to /build in /nix/store/54rs9zhpmph7klk78i83k8awddb2wc4x-libuv-1.23.2...
/nix/store/54rs9zhpmph7klk78i83k8awddb2wc4x-libuv-1.23.2
```
