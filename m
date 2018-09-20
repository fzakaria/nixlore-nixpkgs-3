From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo-gui: 18.08 -> 18.08.1
Date: Thu, 20 Sep 2018 17:16:51 +0000
Message-ID: <47013.c423263478@nixpkgs.nixlore.dev>
In-Reply-To: <47013@nixpkgs.nixlore.dev>
References: <47013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47013#issuecomment-423263478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47013&attempt_id=806b2bed-0988-4228-ad10-8e2aee3e49e7)

Attempted: mediainfo-gui

Partial log (click to expand)
```
make[2]: Leaving directory '/build/MediaInfo/Project/GNU/GUI'
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/GUI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a4qfj8l1x8sy1492imjlv9r41m29w2nx-mediainfo-gui-18.08.1
shrinking /nix/store/a4qfj8l1x8sy1492imjlv9r41m29w2nx-mediainfo-gui-18.08.1/bin/mediainfo-gui
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a4qfj8l1x8sy1492imjlv9r41m29w2nx-mediainfo-gui-18.08.1/bin
patching script interpreter paths in /nix/store/a4qfj8l1x8sy1492imjlv9r41m29w2nx-mediainfo-gui-18.08.1
checking for references to /build in /nix/store/a4qfj8l1x8sy1492imjlv9r41m29w2nx-mediainfo-gui-18.08.1...
/nix/store/a4qfj8l1x8sy1492imjlv9r41m29w2nx-mediainfo-gui-18.08.1
```
