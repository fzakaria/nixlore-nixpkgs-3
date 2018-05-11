From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 18.03.1 -> 18.05
Date: Fri, 11 May 2018 11:24:38 +0000
Message-ID: <40337.c388336897@nixpkgs.nixlore.dev>
In-Reply-To: <40337@nixpkgs.nixlore.dev>
References: <40337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40337#issuecomment-388336897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40337&attempt_id=663f63e5-c385-4423-8f6e-3e2af14e8379)

Attempted: mediainfo

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/CLI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ckclh9xvqkrp4a329s8w294ggv0mm48-mediainfo-18.05
shrinking /nix/store/5ckclh9xvqkrp4a329s8w294ggv0mm48-mediainfo-18.05/bin/mediainfo
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ckclh9xvqkrp4a329s8w294ggv0mm48-mediainfo-18.05/bin
patching script interpreter paths in /nix/store/5ckclh9xvqkrp4a329s8w294ggv0mm48-mediainfo-18.05
checking for references to /build in /nix/store/5ckclh9xvqkrp4a329s8w294ggv0mm48-mediainfo-18.05...
/nix/store/5ckclh9xvqkrp4a329s8w294ggv0mm48-mediainfo-18.05
```
