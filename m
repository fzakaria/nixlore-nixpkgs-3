From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memcached: 1.5.7 -> 1.5.8
Date: Sat, 26 May 2018 20:29:59 +0000
Message-ID: <41110.c392286292@nixpkgs.nixlore.dev>
In-Reply-To: <41110@nixpkgs.nixlore.dev>
References: <41110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41110#issuecomment-392286292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41110&attempt_id=0e7f6e14-0992-435a-aa0a-7f8c80076d04)

Attempted: memcached

Partial log (click to expand)
```
make[1]: Leaving directory '/build/memcached-1.5.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jfhla2f3268dkbi1frd8g1d46cj6f1xm-memcached-1.5.8
shrinking /nix/store/jfhla2f3268dkbi1frd8g1d46cj6f1xm-memcached-1.5.8/bin/memcached
gzipping man pages under /nix/store/jfhla2f3268dkbi1frd8g1d46cj6f1xm-memcached-1.5.8/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jfhla2f3268dkbi1frd8g1d46cj6f1xm-memcached-1.5.8/bin
patching script interpreter paths in /nix/store/jfhla2f3268dkbi1frd8g1d46cj6f1xm-memcached-1.5.8
checking for references to /build in /nix/store/jfhla2f3268dkbi1frd8g1d46cj6f1xm-memcached-1.5.8...
/nix/store/jfhla2f3268dkbi1frd8g1d46cj6f1xm-memcached-1.5.8
```
