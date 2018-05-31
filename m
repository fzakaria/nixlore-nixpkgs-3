From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.DBDPg: disable tests
Date: Thu, 31 May 2018 09:59:58 +0000
Message-ID: <41305.c393480653@nixpkgs.nixlore.dev>
In-Reply-To: <41305@nixpkgs.nixlore.dev>
References: <41305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41305#issuecomment-393480653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41305&attempt_id=25bf0a22-1815-469c-83ea-eeeedff31a3b)

Attempted: perlPackages.DBDPg, hydra

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/96f9iccn8qkyaf40brpxhy75xfgfb7h5-perl-Net-Amazon-S3-0.80-devdoc
gzipping man pages under /nix/store/96f9iccn8qkyaf40brpxhy75xfgfb7h5-perl-Net-Amazon-S3-0.80-devdoc/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/96f9iccn8qkyaf40brpxhy75xfgfb7h5-perl-Net-Amazon-S3-0.80-devdoc
checking for references to /build in /nix/store/96f9iccn8qkyaf40brpxhy75xfgfb7h5-perl-Net-Amazon-S3-0.80-devdoc...
building '/nix/store/xhw5g4lkx4adjhxzyh7d1142ypdgy90n-hydra-perl-deps.drv'...
Use of uninitialized value $path in -e at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahxdzl-builder.pl line 172.
created 1460 symlinks in user environment
cannot build derivation '/nix/store/bjk38xr5mbkxs64d7mfzb1qfs1radzzl-hydra-2017-11-21.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bjk38xr5mbkxs64d7mfzb1qfs1radzzl-hydra-2017-11-21.drv' failed
```
