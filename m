From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.7 -> 0.18.8
Date: Wed, 14 Mar 2018 23:04:30 +0000
Message-ID: <37036.c373204134@nixpkgs.nixlore.dev>
In-Reply-To: <37036@nixpkgs.nixlore.dev>
References: <37036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37036#issuecomment-373204134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37036&attempt_id=3a0a7fce-5388-43a6-af3a-071849558d28)

Attempted: libraw

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/il2s38cvbqqnvzbii2vc3ir854arsnfb-libraw-0.18.8-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/il2s38cvbqqnvzbii2vc3ir854arsnfb-libraw-0.18.8-dev/lib
patching script interpreter paths in /nix/store/il2s38cvbqqnvzbii2vc3ir854arsnfb-libraw-0.18.8-dev
checking for references to /build in /nix/store/il2s38cvbqqnvzbii2vc3ir854arsnfb-libraw-0.18.8-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/sdyw8dnvsjllchs1favypry4j764hyfg-libraw-0.18.8-doc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/sdyw8dnvsjllchs1favypry4j764hyfg-libraw-0.18.8-doc
checking for references to /build in /nix/store/sdyw8dnvsjllchs1favypry4j764hyfg-libraw-0.18.8-doc...
/nix/store/maxx0wsfhyk9nkm8fij8jb97i82d27ia-libraw-0.18.8
```
