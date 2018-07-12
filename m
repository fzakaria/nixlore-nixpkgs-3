From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.44.2 -> 1.44.3
Date: Thu, 12 Jul 2018 03:32:36 +0000
Message-ID: <43352.c404378562@nixpkgs.nixlore.dev>
In-Reply-To: <43352@nixpkgs.nixlore.dev>
References: <43352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43352#issuecomment-404378562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43352&attempt_id=f4f2ee4b-233c-400d-9354-2d972407ffe0)

Attempted: pkgsMusl.e2fsprogs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/v9sbbpkcwyk1sr2q20n0mzc0nlkl94f2-e2fsprogs-1.44.3-man
gzipping man pages under /nix/store/v9sbbpkcwyk1sr2q20n0mzc0nlkl94f2-e2fsprogs-1.44.3-man/share/man/
strip is /nix/store/9xzscgjlx45myl7dc47239wg0y98kc6d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v9sbbpkcwyk1sr2q20n0mzc0nlkl94f2-e2fsprogs-1.44.3-man
checking for references to /build in /nix/store/v9sbbpkcwyk1sr2q20n0mzc0nlkl94f2-e2fsprogs-1.44.3-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/xdak0d697gh1y5m5wwq54z3hb37rprns-e2fsprogs-1.44.3-info
strip is /nix/store/9xzscgjlx45myl7dc47239wg0y98kc6d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xdak0d697gh1y5m5wwq54z3hb37rprns-e2fsprogs-1.44.3-info
checking for references to /build in /nix/store/xdak0d697gh1y5m5wwq54z3hb37rprns-e2fsprogs-1.44.3-info...
/nix/store/x70kq61ijj1y9n9j2b1wkc5ww3yab2j4-e2fsprogs-1.44.3-bin
```
