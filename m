From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Wed, 14 Mar 2018 10:17:25 +0000
Message-ID: <35557.c372970779@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-372970779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35557&attempt_id=c78e57d3-bd80-4605-befe-b90b4b1f6705)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zzzqkmk5wzlx2fawgmym369hdnqzvd8p-FlexGet-2.13.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zzzqkmk5wzlx2fawgmym369hdnqzvd8p-FlexGet-2.13.0/lib  /nix/store/zzzqkmk5wzlx2fawgmym369hdnqzvd8p-FlexGet-2.13.0/bin
patching script interpreter paths in /nix/store/zzzqkmk5wzlx2fawgmym369hdnqzvd8p-FlexGet-2.13.0
checking for references to /build in /nix/store/zzzqkmk5wzlx2fawgmym369hdnqzvd8p-FlexGet-2.13.0...
wrapping `/nix/store/zzzqkmk5wzlx2fawgmym369hdnqzvd8p-FlexGet-2.13.0/bin/flexget-headless'...
wrapping `/nix/store/zzzqkmk5wzlx2fawgmym369hdnqzvd8p-FlexGet-2.13.0/bin/flexget'...
/nix/store/zzzqkmk5wzlx2fawgmym369hdnqzvd8p-FlexGet-2.13.0
```
