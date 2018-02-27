From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.4 -> 1.5.5
Date: Tue, 27 Feb 2018 15:23:40 +0000
Message-ID: <35870.c368914573@nixpkgs.nixlore.dev>
In-Reply-To: <35870@nixpkgs.nixlore.dev>
References: <35870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35870#issuecomment-368914573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35870&attempt_id=e5814e00-bc81-4b28-8873-c4f9be127374)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-memcached-1.5.5.drv-0/memcached-1.5.5'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6b8zx40j50ccjwn2z2s94zsgbzyghzxy-memcached-1.5.5
shrinking /nix/store/6b8zx40j50ccjwn2z2s94zsgbzyghzxy-memcached-1.5.5/bin/memcached
gzipping man pages under /nix/store/6b8zx40j50ccjwn2z2s94zsgbzyghzxy-memcached-1.5.5/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6b8zx40j50ccjwn2z2s94zsgbzyghzxy-memcached-1.5.5/bin 
patching script interpreter paths in /nix/store/6b8zx40j50ccjwn2z2s94zsgbzyghzxy-memcached-1.5.5
checking for references to /tmp/nix-build-memcached-1.5.5.drv-0 in /nix/store/6b8zx40j50ccjwn2z2s94zsgbzyghzxy-memcached-1.5.5...
/nix/store/6b8zx40j50ccjwn2z2s94zsgbzyghzxy-memcached-1.5.5
```
