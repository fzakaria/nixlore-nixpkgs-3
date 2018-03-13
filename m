From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeorion: fix build
Date: Tue, 13 Mar 2018 17:49:47 +0000
Message-ID: <36659.c372757431@nixpkgs.nixlore.dev>
In-Reply-To: <36659@nixpkgs.nixlore.dev>
References: <36659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36659#issuecomment-372757431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36659&attempt_id=b826866d-0093-4dd2-bf94-45b26ddef2b5)

Attempted: freeorion

Partial log (click to expand)
```
shrinking /nix/store/22pg1vhjxnjrk5yv1abskl8xc481rsg7-freeorion-0.4.7.1/lib/freeorion/libGiGiSDL.so
shrinking /nix/store/22pg1vhjxnjrk5yv1abskl8xc481rsg7-freeorion-0.4.7.1/lib/freeorion/libGiGi.so
shrinking /nix/store/22pg1vhjxnjrk5yv1abskl8xc481rsg7-freeorion-0.4.7.1/lib/freeorion/libfreeorionparse.so
shrinking /nix/store/22pg1vhjxnjrk5yv1abskl8xc481rsg7-freeorion-0.4.7.1/lib/freeorion/libfreeorioncommon.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/22pg1vhjxnjrk5yv1abskl8xc481rsg7-freeorion-0.4.7.1/lib  /nix/store/22pg1vhjxnjrk5yv1abskl8xc481rsg7-freeorion-0.4.7.1/bin
patching script interpreter paths in /nix/store/22pg1vhjxnjrk5yv1abskl8xc481rsg7-freeorion-0.4.7.1
/nix/store/22pg1vhjxnjrk5yv1abskl8xc481rsg7-freeorion-0.4.7.1/fixpaths/fix-paths: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/22pg1vhjxnjrk5yv1abskl8xc481rsg7-freeorion-0.4.7.1...
/nix/store/22pg1vhjxnjrk5yv1abskl8xc481rsg7-freeorion-0.4.7.1
```
