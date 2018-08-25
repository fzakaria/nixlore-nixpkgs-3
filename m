From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: remove darwin-specific derivations
Date: Sat, 25 Aug 2018 21:37:26 +0000
Message-ID: <45635.c415998149@nixpkgs.nixlore.dev>
In-Reply-To: <45635@nixpkgs.nixlore.dev>
References: <45635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45635#issuecomment-415998149
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45635&attempt_id=9531deb8-a647-4b54-96c2-7a6de27a0eb3)

Attempted: mesa

Partial log (click to expand)
```
/nix/store/5pmi0nipg846hnz9728db349yjp6ha7c-mesa-noglu-18.1.5/lib/libglapi.0.dylib: fixing dylib
/nix/store/5pmi0nipg846hnz9728db349yjp6ha7c-mesa-noglu-18.1.5/lib/libGLESv1_CM.1.dylib: fixing dylib
/nix/store/5pmi0nipg846hnz9728db349yjp6ha7c-mesa-noglu-18.1.5/lib/libGLESv2.2.dylib: fixing dylib
/nix/store/5pmi0nipg846hnz9728db349yjp6ha7c-mesa-noglu-18.1.5/lib/libGLX_mesa.0.dylib: fixing dylib
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x2r74sqw1xv0bh4dyjbam74qi28100jy-mesa-noglu-18.1.5-dev/lib
patching script interpreter paths in /nix/store/x2r74sqw1xv0bh4dyjbam74qi28100jy-mesa-noglu-18.1.5-dev
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/lv7nyzld0dr50pbcd4xycnc2kf0v4rlk-mesa-noglu-18.1.5-drivers
/nix/store/5pmi0nipg846hnz9728db349yjp6ha7c-mesa-noglu-18.1.5
```
