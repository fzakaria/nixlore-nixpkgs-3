From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.16.2 -> 5.16.6
Date: Sat, 26 May 2018 21:55:51 +0000
Message-ID: <41117.c392290551@nixpkgs.nixlore.dev>
In-Reply-To: <41117@nixpkgs.nixlore.dev>
References: <41117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41117#issuecomment-392290551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41117&attempt_id=bb353b08-c065-460e-8696-d9e92286857c)

Attempted: insomnia

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fwacig2bibhiaa4h7awfnv6ak4m5rh4g-insomnia-5.16.6
shrinking /nix/store/fwacig2bibhiaa4h7awfnv6ak4m5rh4g-insomnia-5.16.6/share/insomnia/insomnia
shrinking /nix/store/fwacig2bibhiaa4h7awfnv6ak4m5rh4g-insomnia-5.16.6/lib/libffmpeg.so
shrinking /nix/store/fwacig2bibhiaa4h7awfnv6ak4m5rh4g-insomnia-5.16.6/lib/libnode.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwacig2bibhiaa4h7awfnv6ak4m5rh4g-insomnia-5.16.6/lib  /nix/store/fwacig2bibhiaa4h7awfnv6ak4m5rh4g-insomnia-5.16.6/bin
patching script interpreter paths in /nix/store/fwacig2bibhiaa4h7awfnv6ak4m5rh4g-insomnia-5.16.6
checking for references to /build in /nix/store/fwacig2bibhiaa4h7awfnv6ak4m5rh4g-insomnia-5.16.6...
/nix/store/fwacig2bibhiaa4h7awfnv6ak4m5rh4g-insomnia-5.16.6
```
