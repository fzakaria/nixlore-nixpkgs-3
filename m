From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taktuk: 3.7.5 -> 3.7.7
Date: Fri, 09 Mar 2018 22:14:55 +0000
Message-ID: <36700.c371960538@nixpkgs.nixlore.dev>
In-Reply-To: <36700@nixpkgs.nixlore.dev>
References: <36700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36700#issuecomment-371960538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36700&attempt_id=b4fed0e9-17e9-4f31-836e-b14fbdb2257f)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/taktuk-3.7.5/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/miqk827z2y0n3x3r0vighav6vs7q8aka-taktuk-3.7.7
shrinking /nix/store/miqk827z2y0n3x3r0vighav6vs7q8aka-taktuk-3.7.7/lib/libtaktuk.so.3.0.0
gzipping man pages under /nix/store/miqk827z2y0n3x3r0vighav6vs7q8aka-taktuk-3.7.7/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/miqk827z2y0n3x3r0vighav6vs7q8aka-taktuk-3.7.7/lib  /nix/store/miqk827z2y0n3x3r0vighav6vs7q8aka-taktuk-3.7.7/bin
patching script interpreter paths in /nix/store/miqk827z2y0n3x3r0vighav6vs7q8aka-taktuk-3.7.7
checking for references to /build in /nix/store/miqk827z2y0n3x3r0vighav6vs7q8aka-taktuk-3.7.7...
/nix/store/miqk827z2y0n3x3r0vighav6vs7q8aka-taktuk-3.7.7
```
