From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.4 -> 4.7.5
Date: Thu, 08 Mar 2018 16:04:01 +0000
Message-ID: <36479.c371533049@nixpkgs.nixlore.dev>
In-Reply-To: <36479@nixpkgs.nixlore.dev>
References: <36479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36479#issuecomment-371533049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36479&attempt_id=61fd0eeb-488f-4135-a9ac-1d9ef1c7bb07)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ambbk2fnj4xvqm35mwdmnnbbzll5z10-samba-4.7.5-dev/lib
patching script interpreter paths in /nix/store/1ambbk2fnj4xvqm35mwdmnnbbzll5z10-samba-4.7.5-dev
checking for references to /build in /nix/store/1ambbk2fnj4xvqm35mwdmnnbbzll5z10-samba-4.7.5-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/f8x0n70mlz5x4a7bfd6x1n3639dki2f7-samba-4.7.5-man
gzipping man pages under /nix/store/f8x0n70mlz5x4a7bfd6x1n3639dki2f7-samba-4.7.5-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/f8x0n70mlz5x4a7bfd6x1n3639dki2f7-samba-4.7.5-man
checking for references to /build in /nix/store/f8x0n70mlz5x4a7bfd6x1n3639dki2f7-samba-4.7.5-man...
/nix/store/c38aj1720f8vqig2v4gpzbzw8j86xlfk-samba-4.7.5
```
