From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: 16.01 -> 17.12, fix build
Date: Sat, 10 Mar 2018 19:09:26 +0000
Message-ID: <36666.c372056601@nixpkgs.nixlore.dev>
In-Reply-To: <36666@nixpkgs.nixlore.dev>
References: <36666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36666#issuecomment-372056601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36666&attempt_id=6cb7253a-33ca-4c9e-905e-dffa58943034)

Partial log (click to expand)
```
shrinking /nix/store/9mds969qddilpyfi5gmfv3dkq35rmh13-codeblocks-17.12/lib/codeblocks/plugins/libclasswizard.so
shrinking /nix/store/9mds969qddilpyfi5gmfv3dkq35rmh13-codeblocks-17.12/lib/codeblocks/plugins/libautosave.so
shrinking /nix/store/9mds969qddilpyfi5gmfv3dkq35rmh13-codeblocks-17.12/lib/codeblocks/plugins/libAstyle.so
shrinking /nix/store/9mds969qddilpyfi5gmfv3dkq35rmh13-codeblocks-17.12/lib/libcodeblocks.so.0.0.1
gzipping man pages under /nix/store/9mds969qddilpyfi5gmfv3dkq35rmh13-codeblocks-17.12/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9mds969qddilpyfi5gmfv3dkq35rmh13-codeblocks-17.12/lib  /nix/store/9mds969qddilpyfi5gmfv3dkq35rmh13-codeblocks-17.12/bin
patching script interpreter paths in /nix/store/9mds969qddilpyfi5gmfv3dkq35rmh13-codeblocks-17.12
checking for references to /build in /nix/store/9mds969qddilpyfi5gmfv3dkq35rmh13-codeblocks-17.12...
/nix/store/9mds969qddilpyfi5gmfv3dkq35rmh13-codeblocks-17.12
```
