From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.6.1 -> 1.7.0
Date: Thu, 22 Mar 2018 23:34:11 +0000
Message-ID: <37668.c375491713@nixpkgs.nixlore.dev>
In-Reply-To: <37668@nixpkgs.nixlore.dev>
References: <37668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37668#issuecomment-375491713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37668&attempt_id=c0f193fb-0f41-4519-a5ed-6865dae07057)

Attempted: libvpx

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/w4d42zjrll5z42dxmg4mnp2p9p3dh9rx-libvpx-1.7.0-dev/lib
patching script interpreter paths in /nix/store/w4d42zjrll5z42dxmg4mnp2p9p3dh9rx-libvpx-1.7.0-dev
checking for references to /build in /nix/store/w4d42zjrll5z42dxmg4mnp2p9p3dh9rx-libvpx-1.7.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/1p45pd8z7zlllwds78lzcy44rv01dj2s-libvpx-1.7.0
shrinking /nix/store/1p45pd8z7zlllwds78lzcy44rv01dj2s-libvpx-1.7.0/lib/libvpx.so.5.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1p45pd8z7zlllwds78lzcy44rv01dj2s-libvpx-1.7.0/lib
patching script interpreter paths in /nix/store/1p45pd8z7zlllwds78lzcy44rv01dj2s-libvpx-1.7.0
checking for references to /build in /nix/store/1p45pd8z7zlllwds78lzcy44rv01dj2s-libvpx-1.7.0...
/nix/store/q26np2w8fjj2cjsgkhklbywd4vvykq67-libvpx-1.7.0-bin
```
