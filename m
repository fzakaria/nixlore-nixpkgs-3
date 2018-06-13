From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: init at 1.15.3
Date: Wed, 13 Jun 2018 22:33:18 +0000
Message-ID: <41950.c397109327@nixpkgs.nixlore.dev>
In-Reply-To: <41950@nixpkgs.nixlore.dev>
References: <41950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41950#issuecomment-397109327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41950&attempt_id=401c0745-409b-4709-961b-389c5864f15c)

Attempted: editline

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9x777lz2lc0mzfgf26j5znr94pap2m8y-editline-1.15.3
shrinking /nix/store/9x777lz2lc0mzfgf26j5znr94pap2m8y-editline-1.15.3/lib/libeditline.so.0.0.0
gzipping man pages under /nix/store/9x777lz2lc0mzfgf26j5znr94pap2m8y-editline-1.15.3/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9x777lz2lc0mzfgf26j5znr94pap2m8y-editline-1.15.3/lib
patching script interpreter paths in /nix/store/9x777lz2lc0mzfgf26j5znr94pap2m8y-editline-1.15.3
checking for references to /build in /nix/store/9x777lz2lc0mzfgf26j5znr94pap2m8y-editline-1.15.3...
/nix/store/9x777lz2lc0mzfgf26j5znr94pap2m8y-editline-1.15.3
```
