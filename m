From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-menu: 3.3.10 -> 3.4.0
Date: Fri, 21 Sep 2018 00:18:28 +0000
Message-ID: <47084.c423374857@nixpkgs.nixlore.dev>
In-Reply-To: <47084@nixpkgs.nixlore.dev>
References: <47084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47084#issuecomment-423374857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47084&attempt_id=4445f51a-74d9-43e3-ae28-eabea8dd9372)

Attempted: deepin.deepin-menu

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w9m260g24k1hdyppb84h4ylpdhd6yi4x-deepin-menu-3.4.0
shrinking /nix/store/w9m260g24k1hdyppb84h4ylpdhd6yi4x-deepin-menu-3.4.0/bin/deepin-menu
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w9m260g24k1hdyppb84h4ylpdhd6yi4x-deepin-menu-3.4.0/bin
patching script interpreter paths in /nix/store/w9m260g24k1hdyppb84h4ylpdhd6yi4x-deepin-menu-3.4.0
checking for references to /build in /nix/store/w9m260g24k1hdyppb84h4ylpdhd6yi4x-deepin-menu-3.4.0...
postPatchMkspecs
/nix/store/w9m260g24k1hdyppb84h4ylpdhd6yi4x-deepin-menu-3.4.0
```
