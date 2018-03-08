From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 4.2.6 -> 4.2.8
Date: Thu, 08 Mar 2018 22:40:27 +0000
Message-ID: <36577.c371649953@nixpkgs.nixlore.dev>
In-Reply-To: <36577@nixpkgs.nixlore.dev>
References: <36577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36577#issuecomment-371649953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36577&attempt_id=9dbf1c84-54c4-4264-ad80-6b4a77d32d5a)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qama0fdw6a1zha95nyvsp1bwmib5qwx3-gramps-4.2.8
gzipping man pages under /nix/store/qama0fdw6a1zha95nyvsp1bwmib5qwx3-gramps-4.2.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qama0fdw6a1zha95nyvsp1bwmib5qwx3-gramps-4.2.8/lib  /nix/store/qama0fdw6a1zha95nyvsp1bwmib5qwx3-gramps-4.2.8/bin
patching script interpreter paths in /nix/store/qama0fdw6a1zha95nyvsp1bwmib5qwx3-gramps-4.2.8
/nix/store/qama0fdw6a1zha95nyvsp1bwmib5qwx3-gramps-4.2.8/bin/.gramps-wrapped: interpreter directive changed from "python -O" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python -O"
checking for references to /build in /nix/store/qama0fdw6a1zha95nyvsp1bwmib5qwx3-gramps-4.2.8...
wrapping `/nix/store/qama0fdw6a1zha95nyvsp1bwmib5qwx3-gramps-4.2.8/bin/.gramps-wrapped'...
/nix/store/qama0fdw6a1zha95nyvsp1bwmib5qwx3-gramps-4.2.8
```
