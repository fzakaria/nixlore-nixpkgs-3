From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 17.12 -> 18.03
Date: Fri, 23 Mar 2018 00:03:53 +0000
Message-ID: <37676.c375496869@nixpkgs.nixlore.dev>
In-Reply-To: <37676@nixpkgs.nixlore.dev>
References: <37676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37676#issuecomment-375496869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37676&attempt_id=a8274baf-0f95-49db-a9b7-47ef88cf8500)

Attempted: mediainfo

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/CLI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wwis5gn4y2ijpgxxl8bjjynb7pnhl3nf-mediainfo-18.03
shrinking /nix/store/wwis5gn4y2ijpgxxl8bjjynb7pnhl3nf-mediainfo-18.03/bin/mediainfo
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wwis5gn4y2ijpgxxl8bjjynb7pnhl3nf-mediainfo-18.03/bin
patching script interpreter paths in /nix/store/wwis5gn4y2ijpgxxl8bjjynb7pnhl3nf-mediainfo-18.03
checking for references to /build in /nix/store/wwis5gn4y2ijpgxxl8bjjynb7pnhl3nf-mediainfo-18.03...
/nix/store/wwis5gn4y2ijpgxxl8bjjynb7pnhl3nf-mediainfo-18.03
```
