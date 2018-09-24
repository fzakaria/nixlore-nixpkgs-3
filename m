From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: patch out glibc instead of local fix so headers are usable
Date: Mon, 24 Sep 2018 16:18:02 +0000
Message-ID: <47278.c424034406@nixpkgs.nixlore.dev>
In-Reply-To: <47278@nixpkgs.nixlore.dev>
References: <47278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47278#issuecomment-424034406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47278&attempt_id=8924d67e-e095-4d85-acc7-5fac0027c189)

Attempted: e2fsprogs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xcn6dc4kqmbwb29dkw5hyl0m9ac3i04b-e2fsprogs-1.44.4-man
gzipping man pages under /nix/store/xcn6dc4kqmbwb29dkw5hyl0m9ac3i04b-e2fsprogs-1.44.4-man/share/man/
strip is /nix/store/338kyqvbhhyr0qayq3mv01k0axc1sld4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xcn6dc4kqmbwb29dkw5hyl0m9ac3i04b-e2fsprogs-1.44.4-man
checking for references to /build in /nix/store/xcn6dc4kqmbwb29dkw5hyl0m9ac3i04b-e2fsprogs-1.44.4-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/wch2q24a54qb93b6mc4cyz6dxk7x3f4y-e2fsprogs-1.44.4-info
strip is /nix/store/338kyqvbhhyr0qayq3mv01k0axc1sld4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wch2q24a54qb93b6mc4cyz6dxk7x3f4y-e2fsprogs-1.44.4-info
checking for references to /build in /nix/store/wch2q24a54qb93b6mc4cyz6dxk7x3f4y-e2fsprogs-1.44.4-info...
/nix/store/74bs912nzzn261y13ifa8c5qsxxlbbq7-e2fsprogs-1.44.4-bin
```
