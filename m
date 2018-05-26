From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.7 -> 1.5.8
Date: Sat, 26 May 2018 20:29:45 +0000
Message-ID: <41110.c392286279@nixpkgs.nixlore.dev>
In-Reply-To: <41110@nixpkgs.nixlore.dev>
References: <41110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41110#issuecomment-392286279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41110&attempt_id=49c3762d-602d-486f-885d-4b133af8468c)

Attempted: memcached

Partial log (click to expand)
```
 /nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 protocol_binary.h '/nix/store/lqp6yamjrbfjsw0w49dxi27b9y39205q-memcached-1.5.8/include/memcached'
make[3]: Leaving directory '/private/tmp/nix-build-memcached-1.5.8.drv-0/memcached-1.5.8'
make[2]: Leaving directory '/private/tmp/nix-build-memcached-1.5.8.drv-0/memcached-1.5.8'
make[1]: Leaving directory '/private/tmp/nix-build-memcached-1.5.8.drv-0/memcached-1.5.8'
post-installation fixup
gzipping man pages under /nix/store/lqp6yamjrbfjsw0w49dxi27b9y39205q-memcached-1.5.8/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lqp6yamjrbfjsw0w49dxi27b9y39205q-memcached-1.5.8/bin
patching script interpreter paths in /nix/store/lqp6yamjrbfjsw0w49dxi27b9y39205q-memcached-1.5.8
/nix/store/lqp6yamjrbfjsw0w49dxi27b9y39205q-memcached-1.5.8
```
