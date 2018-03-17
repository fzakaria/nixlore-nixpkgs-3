From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.5 -> 1.5.6
Date: Sat, 17 Mar 2018 05:57:48 +0000
Message-ID: <37217.c373896931@nixpkgs.nixlore.dev>
In-Reply-To: <37217@nixpkgs.nixlore.dev>
References: <37217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37217#issuecomment-373896931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37217&attempt_id=209c0877-32e1-4c75-a98b-31c65bbbe024)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-memcached-1.5.6.drv-0/memcached-1.5.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d6hf5flqvv4cw0pfbbnx8m99gs1apsk0-memcached-1.5.6
shrinking /nix/store/d6hf5flqvv4cw0pfbbnx8m99gs1apsk0-memcached-1.5.6/bin/memcached
gzipping man pages under /nix/store/d6hf5flqvv4cw0pfbbnx8m99gs1apsk0-memcached-1.5.6/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d6hf5flqvv4cw0pfbbnx8m99gs1apsk0-memcached-1.5.6/bin 
patching script interpreter paths in /nix/store/d6hf5flqvv4cw0pfbbnx8m99gs1apsk0-memcached-1.5.6
checking for references to /tmp/nix-build-memcached-1.5.6.drv-0 in /nix/store/d6hf5flqvv4cw0pfbbnx8m99gs1apsk0-memcached-1.5.6...
/nix/store/d6hf5flqvv4cw0pfbbnx8m99gs1apsk0-memcached-1.5.6
```
