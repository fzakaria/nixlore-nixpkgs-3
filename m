From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.22.2 -> 2.22.3
Date: Thu, 01 Nov 2018 23:58:25 +0000
Message-ID: <49570.c435226477@nixpkgs.nixlore.dev>
In-Reply-To: <49570@nixpkgs.nixlore.dev>
References: <49570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49570#issuecomment-435226477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49570&attempt_id=fd52e799-b744-4050-b428-4222e57cb43b)

Attempted: webkitgtk222x

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1na3cvylm293fx9sarqrz68i99gl16m-webkitgtk-2.22.3/lib  /nix/store/f1na3cvylm293fx9sarqrz68i99gl16m-webkitgtk-2.22.3/libexec  /nix/store/f1na3cvylm293fx9sarqrz68i99gl16m-webkitgtk-2.22.3/bin
patching script interpreter paths in /nix/store/f1na3cvylm293fx9sarqrz68i99gl16m-webkitgtk-2.22.3
checking for references to /build in /nix/store/f1na3cvylm293fx9sarqrz68i99gl16m-webkitgtk-2.22.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/0nzfzr83s8dpchyxvgfjib8sk7z5hfxg-webkitgtk-2.22.3-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0nzfzr83s8dpchyxvgfjib8sk7z5hfxg-webkitgtk-2.22.3-dev/lib
patching script interpreter paths in /nix/store/0nzfzr83s8dpchyxvgfjib8sk7z5hfxg-webkitgtk-2.22.3-dev
checking for references to /build in /nix/store/0nzfzr83s8dpchyxvgfjib8sk7z5hfxg-webkitgtk-2.22.3-dev...
/nix/store/f1na3cvylm293fx9sarqrz68i99gl16m-webkitgtk-2.22.3
```
