From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.10 -> 1.5.11
Date: Sun, 14 Oct 2018 13:00:59 +0000
Message-ID: <48400.c429624638@nixpkgs.nixlore.dev>
In-Reply-To: <48400@nixpkgs.nixlore.dev>
References: <48400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48400#issuecomment-429624638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48400&attempt_id=f9aa3376-8266-44ad-8c2a-d86018a36140)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.11'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yc4mahh1iy04mwsm7rnlw51dih4bajqz-memcached-1.5.11
shrinking /nix/store/yc4mahh1iy04mwsm7rnlw51dih4bajqz-memcached-1.5.11/bin/memcached
gzipping man pages under /nix/store/yc4mahh1iy04mwsm7rnlw51dih4bajqz-memcached-1.5.11/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yc4mahh1iy04mwsm7rnlw51dih4bajqz-memcached-1.5.11/bin
patching script interpreter paths in /nix/store/yc4mahh1iy04mwsm7rnlw51dih4bajqz-memcached-1.5.11
checking for references to /build in /nix/store/yc4mahh1iy04mwsm7rnlw51dih4bajqz-memcached-1.5.11...
/nix/store/yc4mahh1iy04mwsm7rnlw51dih4bajqz-memcached-1.5.11
```
