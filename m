From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lxqt: 0.12.0 -> 0.13.0
Date: Wed, 23 May 2018 11:31:43 +0000
Message-ID: <40982.c391314264@nixpkgs.nixlore.dev>
In-Reply-To: <40982@nixpkgs.nixlore.dev>
References: <40982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40982#issuecomment-391314264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40982&attempt_id=191f5b0a-eeb7-4f86-ac75-f550a51fe066)

Attempted: pcmanfm-qt

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0a83cd1by12mn8a5ihajh3g924g8370i-pcmanfm-qt-0.13.0
shrinking /nix/store/0a83cd1by12mn8a5ihajh3g924g8370i-pcmanfm-qt-0.13.0/bin/pcmanfm-qt
gzipping man pages under /nix/store/0a83cd1by12mn8a5ihajh3g924g8370i-pcmanfm-qt-0.13.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0a83cd1by12mn8a5ihajh3g924g8370i-pcmanfm-qt-0.13.0/bin
patching script interpreter paths in /nix/store/0a83cd1by12mn8a5ihajh3g924g8370i-pcmanfm-qt-0.13.0
checking for references to /build in /nix/store/0a83cd1by12mn8a5ihajh3g924g8370i-pcmanfm-qt-0.13.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/0a83cd1by12mn8a5ihajh3g924g8370i-pcmanfm-qt-0.13.0
```
