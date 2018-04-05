From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd 238: bump revision for upstream bugfixes
Date: Thu, 05 Apr 2018 16:32:39 +0000
Message-ID: <38475.c378997278@nixpkgs.nixlore.dev>
In-Reply-To: <38475@nixpkgs.nixlore.dev>
References: <38475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38475#issuecomment-378997278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38475&attempt_id=254cfab2-8dc7-40f8-9bde-528967fe4e3e)

Attempted: systemd

Partial log (click to expand)
```
gzipping man pages under /nix/store/88xmws99fh9v2rz1bakalpj6zp7w2f3h-systemd-238-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/88xmws99fh9v2rz1bakalpj6zp7w2f3h-systemd-238-man
checking for references to /tmp/nix-build-systemd-238.drv-0 in /nix/store/88xmws99fh9v2rz1bakalpj6zp7w2f3h-systemd-238-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/1c76rg8fcqj000djpyax6zp20r6cbhcj-systemd-238-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/b
in/strip
stripping (with command strip and flags -S) in /nix/store/1c76rg8fcqj000djpyax6zp20r6cbhcj-systemd-238-dev/lib 
patching script interpreter paths in /nix/store/1c76rg8fcqj000djpyax6zp20r6cbhcj-systemd-238-dev
checking for references to /tmp/nix-build-systemd-238.drv-0 in /nix/store/1c76rg8fcqj000djpyax6zp20r6cbhcj-systemd-238-dev...
```
