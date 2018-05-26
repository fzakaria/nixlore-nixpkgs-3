From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.7 -> 1.5.8
Date: Sat, 26 May 2018 20:30:25 +0000
Message-ID: <41110.c392286321@nixpkgs.nixlore.dev>
In-Reply-To: <41110@nixpkgs.nixlore.dev>
References: <41110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41110#issuecomment-392286321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41110&attempt_id=7753b04c-7532-4b2c-acdf-a4229cdfae25)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9vjxm0bp523lsbd51kxgrfs88zrahycz-memcached-1.5.8
shrinking /nix/store/9vjxm0bp523lsbd51kxgrfs88zrahycz-memcached-1.5.8/bin/memcached
gzipping man pages under /nix/store/9vjxm0bp523lsbd51kxgrfs88zrahycz-memcached-1.5.8/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vjxm0bp523lsbd51kxgrfs88zrahycz-memcached-1.5.8/bin
patching script interpreter paths in /nix/store/9vjxm0bp523lsbd51kxgrfs88zrahycz-memcached-1.5.8
checking for references to /build in /nix/store/9vjxm0bp523lsbd51kxgrfs88zrahycz-memcached-1.5.8...
/nix/store/9vjxm0bp523lsbd51kxgrfs88zrahycz-memcached-1.5.8
```
