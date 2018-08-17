From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.9 -> 1.5.10
Date: Fri, 17 Aug 2018 05:37:59 +0000
Message-ID: <45190.c413762842@nixpkgs.nixlore.dev>
In-Reply-To: <45190@nixpkgs.nixlore.dev>
References: <45190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45190#issuecomment-413762842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45190&attempt_id=c0962cfb-642f-4aa2-9eac-7ff70cd2e906)

Attempted: memcached

Partial log (click to expand)
```
 /nix/store/ky1iq8hmr1b958d8fcaggpyaxhnfa8a6-coreutils-8.29/bin/install -c -m 644 protocol_binary.h '/nix/store/7in9fhp636lyiw2cwb0iq000dqsa4lfk-memcached-1.5.10/include/memcached'
make[3]: Leaving directory '/private/tmp/nix-build-memcached-1.5.10.drv-0/memcached-1.5.10'
make[2]: Leaving directory '/private/tmp/nix-build-memcached-1.5.10.drv-0/memcached-1.5.10'
make[1]: Leaving directory '/private/tmp/nix-build-memcached-1.5.10.drv-0/memcached-1.5.10'
post-installation fixup
gzipping man pages under /nix/store/7in9fhp636lyiw2cwb0iq000dqsa4lfk-memcached-1.5.10/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7in9fhp636lyiw2cwb0iq000dqsa4lfk-memcached-1.5.10/bin
patching script interpreter paths in /nix/store/7in9fhp636lyiw2cwb0iq000dqsa4lfk-memcached-1.5.10
/nix/store/7in9fhp636lyiw2cwb0iq000dqsa4lfk-memcached-1.5.10
```
