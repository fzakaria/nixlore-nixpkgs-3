From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pamix: 1.5 -> 1.6
Date: Sat, 24 Feb 2018 07:45:34 +0000
Message-ID: <35437.c368208622@nixpkgs.nixlore.dev>
In-Reply-To: <35437@nixpkgs.nixlore.dev>
References: <35437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35437#issuecomment-368208622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35437&attempt_id=bdda59a0-6c7b-47e5-9f83-8474c11c3246)

Partial log (click to expand)
```
-- Installing: /nix/store/nsk4w78wphkryksn9i5726ww3lgmafv3-pamix-1.6/share/man/man1/pamix.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nsk4w78wphkryksn9i5726ww3lgmafv3-pamix-1.6
shrinking /nix/store/nsk4w78wphkryksn9i5726ww3lgmafv3-pamix-1.6/bin/pamix
gzipping man pages under /nix/store/nsk4w78wphkryksn9i5726ww3lgmafv3-pamix-1.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nsk4w78wphkryksn9i5726ww3lgmafv3-pamix-1.6/bin
patching script interpreter paths in /nix/store/nsk4w78wphkryksn9i5726ww3lgmafv3-pamix-1.6
checking for references to /build in /nix/store/nsk4w78wphkryksn9i5726ww3lgmafv3-pamix-1.6...
/nix/store/nsk4w78wphkryksn9i5726ww3lgmafv3-pamix-1.6
```
