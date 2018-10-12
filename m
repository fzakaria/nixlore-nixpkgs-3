From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Fri, 12 Oct 2018 22:12:15 +0000
Message-ID: <47965.c429477044@nixpkgs.nixlore.dev>
In-Reply-To: <47965@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#issuecomment-429477044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47965&attempt_id=f70d0c7c-fbcd-4ff3-b192-ddf5fe29fa19)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/8ws99jy5d38ga58vhqf9adfckqdha8wg-zstd-1.3.6/bin/zstd
shrinking /nix/store/8ws99jy5d38ga58vhqf9adfckqdha8wg-zstd-1.3.6/lib/libzstd.so.1.3.6
gzipping man pages under /nix/store/8ws99jy5d38ga58vhqf9adfckqdha8wg-zstd-1.3.6/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ws99jy5d38ga58vhqf9adfckqdha8wg-zstd-1.3.6/lib  /nix/store/8ws99jy5d38ga58vhqf9adfckqdha8wg-zstd-1.3.6/bin
patching script interpreter paths in /nix/store/8ws99jy5d38ga58vhqf9adfckqdha8wg-zstd-1.3.6
/nix/store/8ws99jy5d38ga58vhqf9adfckqdha8wg-zstd-1.3.6/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/8ws99jy5d38ga58vhqf9adfckqdha8wg-zstd-1.3.6/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8ws99jy5d38ga58vhqf9adfckqdha8wg-zstd-1.3.6...
/nix/store/8ws99jy5d38ga58vhqf9adfckqdha8wg-zstd-1.3.6
```
