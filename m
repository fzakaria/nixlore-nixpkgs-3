From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.23.1 -> 1.23.2
Date: Fri, 09 Nov 2018 18:06:31 +0000
Message-ID: <50044.c437444650@nixpkgs.nixlore.dev>
In-Reply-To: <50044@nixpkgs.nixlore.dev>
References: <50044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50044#issuecomment-437444650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50044&attempt_id=9c57b600-a2cb-4d01-8bb1-0499a4f8cd10)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/3yk81qfdwmdbm3jahks54ss4pq4vvz6y-coreutils-8.30/bin/install -c -m 644 include/uv/errno.h include/uv/threadpool.h include/uv/version.h include/uv/unix.h include/uv/linux.h '/nix/store/30acz11bir216whrsrci7k0fif0y66rk-libuv-1.23.2/include/uv'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/30acz11bir216whrsrci7k0fif0y66rk-libuv-1.23.2
shrinking /nix/store/30acz11bir216whrsrci7k0fif0y66rk-libuv-1.23.2/lib/libuv.so.1.0.0
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/30acz11bir216whrsrci7k0fif0y66rk-libuv-1.23.2/lib
patching script interpreter paths in /nix/store/30acz11bir216whrsrci7k0fif0y66rk-libuv-1.23.2
checking for references to /build in /nix/store/30acz11bir216whrsrci7k0fif0y66rk-libuv-1.23.2...
/nix/store/30acz11bir216whrsrci7k0fif0y66rk-libuv-1.23.2
```
