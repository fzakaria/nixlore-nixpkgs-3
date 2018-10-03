From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.23.0 -> 1.23.1
Date: Wed, 03 Oct 2018 15:54:06 +0000
Message-ID: <47763.c426690605@nixpkgs.nixlore.dev>
In-Reply-To: <47763@nixpkgs.nixlore.dev>
References: <47763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47763#issuecomment-426690605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47763&attempt_id=2be36890-bac2-430f-94d2-526a5100293b)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/2d1zh8xikmrx050k7g58fnkfi6080y31-coreutils-8.30/bin/mkdir -p '/nix/store/86pf9z6j46qnb5iyxj238aj1w3jafvwq-libuv-1.23.1/lib/pkgconfig'
 /nix/store/2d1zh8xikmrx050k7g58fnkfi6080y31-coreutils-8.30/bin/install -c -m 644 libuv.pc '/nix/store/86pf9z6j46qnb5iyxj238aj1w3jafvwq-libuv-1.23.1/lib/pkgconfig'
 /nix/store/2d1zh8xikmrx050k7g58fnkfi6080y31-coreutils-8.30/bin/mkdir -p '/nix/store/86pf9z6j46qnb5iyxj238aj1w3jafvwq-libuv-1.23.1/include/uv'
 /nix/store/2d1zh8xikmrx050k7g58fnkfi6080y31-coreutils-8.30/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/darwin.h include/uv/pthread-barrier.h '/nix/store/86pf9z6j46qnb5iyxj238aj1w3jafvwq-libuv-1.23.1/include/uv'
make[1]: Leaving directory '/private/tmp/nix-build-libuv-1.23.1.drv-0/source'
post-installation fixup
strip is /nix/store/l7hdqz14pdkwq7fq7k9vqnrn3zs6npxb-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/86pf9z6j46qnb5iyxj238aj1w3jafvwq-libuv-1.23.1/lib
patching script interpreter paths in /nix/store/86pf9z6j46qnb5iyxj238aj1w3jafvwq-libuv-1.23.1
/nix/store/86pf9z6j46qnb5iyxj238aj1w3jafvwq-libuv-1.23.1
```
