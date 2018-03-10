From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Sat, 10 Mar 2018 14:08:25 +0000
Message-ID: <34416.c372032652@nixpkgs.nixlore.dev>
In-Reply-To: <34416@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#issuecomment-372032652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34416&attempt_id=cce72758-1ebd-4133-8740-5660c9fab74c)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bgzda7ihx8zpb02gaygxy86fic85k7wa-ibus-kkc-1.5.22
shrinking /nix/store/bgzda7ihx8zpb02gaygxy86fic85k7wa-ibus-kkc-1.5.22/libexec/ibus-setup-kkc
shrinking /nix/store/bgzda7ihx8zpb02gaygxy86fic85k7wa-ibus-kkc-1.5.22/libexec/ibus-engine-kkc
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bgzda7ihx8zpb02gaygxy86fic85k7wa-ibus-kkc-1.5.22/libexec
patching script interpreter paths in /nix/store/bgzda7ihx8zpb02gaygxy86fic85k7wa-ibus-kkc-1.5.22
checking for references to /build in /nix/store/bgzda7ihx8zpb02gaygxy86fic85k7wa-ibus-kkc-1.5.22...
/nix/store/bgzda7ihx8zpb02gaygxy86fic85k7wa-ibus-kkc-1.5.22
```
