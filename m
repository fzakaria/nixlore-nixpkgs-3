From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qesteidutil: Fixes build from Qt upgrade.
Date: Wed, 05 Sep 2018 02:43:07 +0000
Message-ID: <46083.c418581459@nixpkgs.nixlore.dev>
In-Reply-To: <46083@nixpkgs.nixlore.dev>
References: <46083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46083#issuecomment-418581459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46083&attempt_id=4a0d11c8-0870-4a51-8e2f-5fb2ccf714a8)

Attempted: qesteidutil

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/92i0yk7qh6vza1a3sbgmff6bcr2h2bil-qesteidutil-3.12.10
shrinking /nix/store/92i0yk7qh6vza1a3sbgmff6bcr2h2bil-qesteidutil-3.12.10/bin/qesteidutil
gzipping man pages under /nix/store/92i0yk7qh6vza1a3sbgmff6bcr2h2bil-qesteidutil-3.12.10/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/92i0yk7qh6vza1a3sbgmff6bcr2h2bil-qesteidutil-3.12.10/bin
patching script interpreter paths in /nix/store/92i0yk7qh6vza1a3sbgmff6bcr2h2bil-qesteidutil-3.12.10
checking for references to /build in /nix/store/92i0yk7qh6vza1a3sbgmff6bcr2h2bil-qesteidutil-3.12.10...
postPatchMkspecs
/nix/store/92i0yk7qh6vza1a3sbgmff6bcr2h2bil-qesteidutil-3.12.10
```
