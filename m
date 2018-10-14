From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.libopenshot: 0.2.1 -> 0.2.2
Date: Sun, 14 Oct 2018 14:34:32 +0000
Message-ID: <48410.c429631382@nixpkgs.nixlore.dev>
In-Reply-To: <48410@nixpkgs.nixlore.dev>
References: <48410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48410#issuecomment-429631382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48410&attempt_id=d1c4f249-9cfd-46d6-9774-8e713d8cdfc3)

Attempted: libsForQt5.libopenshot

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a8rsxv361vhc9hw4hahy1w8h5xh8nf3p-libopenshot-0.2.2
shrinking /nix/store/a8rsxv361vhc9hw4hahy1w8h5xh8nf3p-libopenshot-0.2.2/lib/python3.6/site-packages/_openshot.so
shrinking /nix/store/a8rsxv361vhc9hw4hahy1w8h5xh8nf3p-libopenshot-0.2.2/lib/libopenshot.so.0.2.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a8rsxv361vhc9hw4hahy1w8h5xh8nf3p-libopenshot-0.2.2/lib
patching script interpreter paths in /nix/store/a8rsxv361vhc9hw4hahy1w8h5xh8nf3p-libopenshot-0.2.2
checking for references to /build in /nix/store/a8rsxv361vhc9hw4hahy1w8h5xh8nf3p-libopenshot-0.2.2...
postPatchMkspecs
/nix/store/a8rsxv361vhc9hw4hahy1w8h5xh8nf3p-libopenshot-0.2.2
```
