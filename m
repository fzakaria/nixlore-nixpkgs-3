From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 18.03 -> 18.03.1
Date: Fri, 20 Apr 2018 09:40:59 +0000
Message-ID: <39213.c383043848@nixpkgs.nixlore.dev>
In-Reply-To: <39213@nixpkgs.nixlore.dev>
References: <39213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39213#issuecomment-383043848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39213&attempt_id=268c25b7-1bed-4481-9bb7-cbc60094ad4e)

Attempted: mediainfo

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/CLI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jw7xbadzlavx5k13ij9686f8cyylbhyz-mediainfo-18.03.1
shrinking /nix/store/jw7xbadzlavx5k13ij9686f8cyylbhyz-mediainfo-18.03.1/bin/mediainfo
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jw7xbadzlavx5k13ij9686f8cyylbhyz-mediainfo-18.03.1/bin
patching script interpreter paths in /nix/store/jw7xbadzlavx5k13ij9686f8cyylbhyz-mediainfo-18.03.1
checking for references to /build in /nix/store/jw7xbadzlavx5k13ij9686f8cyylbhyz-mediainfo-18.03.1...
/nix/store/jw7xbadzlavx5k13ij9686f8cyylbhyz-mediainfo-18.03.1
```
