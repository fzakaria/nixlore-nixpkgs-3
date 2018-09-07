From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 18.05 -> 18.08
Date: Fri, 07 Sep 2018 00:38:18 +0000
Message-ID: <46245.c419284324@nixpkgs.nixlore.dev>
In-Reply-To: <46245@nixpkgs.nixlore.dev>
References: <46245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46245#issuecomment-419284324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46245&attempt_id=d8112ed8-618a-47ca-91b6-c2509c142b9b)

Attempted: mediainfo

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/CLI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mx9n16lyy3c2i8kgxlw25snd0xyryi89-mediainfo-18.08
shrinking /nix/store/mx9n16lyy3c2i8kgxlw25snd0xyryi89-mediainfo-18.08/bin/mediainfo
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mx9n16lyy3c2i8kgxlw25snd0xyryi89-mediainfo-18.08/bin
patching script interpreter paths in /nix/store/mx9n16lyy3c2i8kgxlw25snd0xyryi89-mediainfo-18.08
checking for references to /build in /nix/store/mx9n16lyy3c2i8kgxlw25snd0xyryi89-mediainfo-18.08...
/nix/store/mx9n16lyy3c2i8kgxlw25snd0xyryi89-mediainfo-18.08
```
