From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.6 -> 1.5.7
Date: Sat, 31 Mar 2018 10:25:20 +0000
Message-ID: <38201.c377682954@nixpkgs.nixlore.dev>
In-Reply-To: <38201@nixpkgs.nixlore.dev>
References: <38201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38201#issuecomment-377682954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38201&attempt_id=e65dfeed-47a5-4f2f-ba92-b74a0b2f96ec)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8a9nnfq8nk5px6paswgxr0skb2m6lrrn-memcached-1.5.7
shrinking /nix/store/8a9nnfq8nk5px6paswgxr0skb2m6lrrn-memcached-1.5.7/bin/memcached
gzipping man pages under /nix/store/8a9nnfq8nk5px6paswgxr0skb2m6lrrn-memcached-1.5.7/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8a9nnfq8nk5px6paswgxr0skb2m6lrrn-memcached-1.5.7/bin
patching script interpreter paths in /nix/store/8a9nnfq8nk5px6paswgxr0skb2m6lrrn-memcached-1.5.7
checking for references to /build in /nix/store/8a9nnfq8nk5px6paswgxr0skb2m6lrrn-memcached-1.5.7...
/nix/store/8a9nnfq8nk5px6paswgxr0skb2m6lrrn-memcached-1.5.7
```
