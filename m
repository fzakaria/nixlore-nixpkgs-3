From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compsize: init at 2018-04-07
Date: Sat, 12 May 2018 22:00:57 +0000
Message-ID: <40217.c388586288@nixpkgs.nixlore.dev>
In-Reply-To: <40217@nixpkgs.nixlore.dev>
References: <40217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40217#issuecomment-388586288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40217&attempt_id=115f5280-8303-4d44-9779-a45d5e5126ee)

Attempted: compsize

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/18dv8bdjdi00nq7g4lzd16mcj6xanxvf-compsize-2018-04-07
shrinking /nix/store/18dv8bdjdi00nq7g4lzd16mcj6xanxvf-compsize-2018-04-07/bin/compsize
gzipping man pages under /nix/store/18dv8bdjdi00nq7g4lzd16mcj6xanxvf-compsize-2018-04-07/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/18dv8bdjdi00nq7g4lzd16mcj6xanxvf-compsize-2018-04-07/bin
patching script interpreter paths in /nix/store/18dv8bdjdi00nq7g4lzd16mcj6xanxvf-compsize-2018-04-07
checking for references to /build in /nix/store/18dv8bdjdi00nq7g4lzd16mcj6xanxvf-compsize-2018-04-07...
/nix/store/18dv8bdjdi00nq7g4lzd16mcj6xanxvf-compsize-2018-04-07
```
