From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] securefs: 0.3.2 -> 0.8.1
Date: Wed, 28 Feb 2018 18:27:23 +0000
Message-ID: <36017.c369335213@nixpkgs.nixlore.dev>
In-Reply-To: <36017@nixpkgs.nixlore.dev>
References: <36017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36017#issuecomment-369335213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36017&attempt_id=f19a184f-5836-47cd-8734-c72744a13f3c)

Partial log (click to expand)
```
-- Install configuration: "Release"
-- Installing: /nix/store/wm9ra2fgj4ksr1zgf3d52r1mbrj5q2gr-securefs-0.8.1/bin/securefs
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wm9ra2fgj4ksr1zgf3d52r1mbrj5q2gr-securefs-0.8.1
shrinking /nix/store/wm9ra2fgj4ksr1zgf3d52r1mbrj5q2gr-securefs-0.8.1/bin/securefs
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wm9ra2fgj4ksr1zgf3d52r1mbrj5q2gr-securefs-0.8.1/bin
patching script interpreter paths in /nix/store/wm9ra2fgj4ksr1zgf3d52r1mbrj5q2gr-securefs-0.8.1
checking for references to /build in /nix/store/wm9ra2fgj4ksr1zgf3d52r1mbrj5q2gr-securefs-0.8.1...
/nix/store/wm9ra2fgj4ksr1zgf3d52r1mbrj5q2gr-securefs-0.8.1
```
