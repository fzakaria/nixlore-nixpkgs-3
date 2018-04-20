From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 18.03 -> 18.03.1
Date: Fri, 20 Apr 2018 09:46:32 +0000
Message-ID: <39213.c383045254@nixpkgs.nixlore.dev>
In-Reply-To: <39213@nixpkgs.nixlore.dev>
References: <39213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39213#issuecomment-383045254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39213&attempt_id=d57d3407-82de-480f-8cc5-77dcb5f40c9a)

Attempted: mediainfo

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/CLI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dvic2vv7f0hia0f0hswqzijr2ripzwzj-mediainfo-18.03.1
shrinking /nix/store/dvic2vv7f0hia0f0hswqzijr2ripzwzj-mediainfo-18.03.1/bin/mediainfo
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dvic2vv7f0hia0f0hswqzijr2ripzwzj-mediainfo-18.03.1/bin
patching script interpreter paths in /nix/store/dvic2vv7f0hia0f0hswqzijr2ripzwzj-mediainfo-18.03.1
checking for references to /build in /nix/store/dvic2vv7f0hia0f0hswqzijr2ripzwzj-mediainfo-18.03.1...
/nix/store/dvic2vv7f0hia0f0hswqzijr2ripzwzj-mediainfo-18.03.1
```
