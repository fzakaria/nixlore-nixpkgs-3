From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openal: 1.18.2 -> 1.19.0
Date: Thu, 20 Sep 2018 15:01:36 +0000
Message-ID: <46991.c423216782@nixpkgs.nixlore.dev>
In-Reply-To: <46991@nixpkgs.nixlore.dev>
References: <46991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46991#issuecomment-423216782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46991&attempt_id=69dc281c-e152-4b20-b81d-9a5751819c07)

Attempted: openal

Partial log (click to expand)
```
shrinking /nix/store/wcg6cmcrmn9sabjpx8yvwwmapgjlsvck-openal-soft-1.19.0/bin/alrecord
shrinking /nix/store/wcg6cmcrmn9sabjpx8yvwwmapgjlsvck-openal-soft-1.19.0/bin/altonegen
shrinking /nix/store/wcg6cmcrmn9sabjpx8yvwwmapgjlsvck-openal-soft-1.19.0/bin/makehrtf
shrinking /nix/store/wcg6cmcrmn9sabjpx8yvwwmapgjlsvck-openal-soft-1.19.0/bin/openal-info
shrinking /nix/store/wcg6cmcrmn9sabjpx8yvwwmapgjlsvck-openal-soft-1.19.0/lib/libopenal.so.1.19.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wcg6cmcrmn9sabjpx8yvwwmapgjlsvck-openal-soft-1.19.0/lib  /nix/store/wcg6cmcrmn9sabjpx8yvwwmapgjlsvck-openal-soft-1.19.0/bin
patching script interpreter paths in /nix/store/wcg6cmcrmn9sabjpx8yvwwmapgjlsvck-openal-soft-1.19.0
checking for references to /build in /nix/store/wcg6cmcrmn9sabjpx8yvwwmapgjlsvck-openal-soft-1.19.0...
/nix/store/wcg6cmcrmn9sabjpx8yvwwmapgjlsvck-openal-soft-1.19.0
```
