From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Wed, 14 Mar 2018 20:23:39 +0000
Message-ID: <35557.c373162036@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-373162036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35557&attempt_id=ab9f6436-fc40-4f42-91d0-a8e9d34fe533)

Attempted: flexget

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mcda3srfd3w10zylfd8amdqfb33r4qgs-FlexGet-2.13.5
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mcda3srfd3w10zylfd8amdqfb33r4qgs-FlexGet-2.13.5/lib  /nix/store/mcda3srfd3w10zylfd8amdqfb33r4qgs-FlexGet-2.13.5/bin
patching script interpreter paths in /nix/store/mcda3srfd3w10zylfd8amdqfb33r4qgs-FlexGet-2.13.5
checking for references to /build in /nix/store/mcda3srfd3w10zylfd8amdqfb33r4qgs-FlexGet-2.13.5...
wrapping `/nix/store/mcda3srfd3w10zylfd8amdqfb33r4qgs-FlexGet-2.13.5/bin/flexget-headless'...
wrapping `/nix/store/mcda3srfd3w10zylfd8amdqfb33r4qgs-FlexGet-2.13.5/bin/flexget'...
/nix/store/mcda3srfd3w10zylfd8amdqfb33r4qgs-FlexGet-2.13.5
```
