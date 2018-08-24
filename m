From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.21.0 -> 1.23.0
Date: Fri, 24 Aug 2018 09:29:32 +0000
Message-ID: <45562.c415705890@nixpkgs.nixlore.dev>
In-Reply-To: <45562@nixpkgs.nixlore.dev>
References: <45562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45562#issuecomment-415705890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45562&attempt_id=194715ab-47b0-45b4-a52e-e131c649d227)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/s1611b09rakv7k80gb4x66fi3hgpbnn1-coreutils-8.29/bin/mkdir -p '/nix/store/2cpya6w8cgc1g189mzv0kn0nq8dbmm4w-libuv-1.23.0/lib/pkgconfig'
 /nix/store/s1611b09rakv7k80gb4x66fi3hgpbnn1-coreutils-8.29/bin/install -c -m 644 libuv.pc '/nix/store/2cpya6w8cgc1g189mzv0kn0nq8dbmm4w-libuv-1.23.0/lib/pkgconfig'
 /nix/store/s1611b09rakv7k80gb4x66fi3hgpbnn1-coreutils-8.29/bin/mkdir -p '/nix/store/2cpya6w8cgc1g189mzv0kn0nq8dbmm4w-libuv-1.23.0/include/uv'
 /nix/store/s1611b09rakv7k80gb4x66fi3hgpbnn1-coreutils-8.29/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/darwin.h include/uv/pthread-barrier.h '/nix/store/2cpya6w8cgc1g189mzv0kn0nq8dbmm4w-libuv-1.23.0/include/uv'
make[1]: Leaving directory '/private/tmp/nix-build-libuv-1.23.0.drv-0/source'
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2cpya6w8cgc1g189mzv0kn0nq8dbmm4w-libuv-1.23.0/lib
patching script interpreter paths in /nix/store/2cpya6w8cgc1g189mzv0kn0nq8dbmm4w-libuv-1.23.0
/nix/store/2cpya6w8cgc1g189mzv0kn0nq8dbmm4w-libuv-1.23.0
```
