From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: don't set dontPatchELF
Date: Wed, 06 Mar 2019 12:34:00 +0000
Message-ID: <55566.c470090805@nixpkgs.nixlore.dev>
In-Reply-To: <55566@nixpkgs.nixlore.dev>
References: <55566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55566#issuecomment-470090805
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/3njk9qn9k26lfpihp60syqlxriqd5r4b-zoom_x86_64.tar.xz
source root is zoom
setting SOURCE_DATE_EPOCH to timestamp 1548006393 of file zoom/zoom
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
glibPreFixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121
shrinking /nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121/share/zoom-us/ZoomLauncher
shrinking /nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121/share/zoom-us/zoom
shrinking /nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121/share/zoom-us/zopen
strip is /nix/store/gqq2w8a0yb3ksx9h9iilp73x5hib3rwi-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121/bin 
patching script interpreter paths in /nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121
/nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121/share/zoom-us/zoomlinux: interpreter directive changed from "/bin/bash" to "/nix/store/53wi068kjrqfr2j0hzcxhbw2xaa990jr-bash-4.4-p23/bin/bash"
/nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121/share/zoom-us/zoom.sh: interpreter directive changed from "/bin/sh" to "/nix/store/53wi068kjrqfr2j0hzcxhbw2xaa990jr-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121...
automatically fixing dependencies for ELF files
/nix/store/71d65fplq44y9yn2fvkpn2d3hrszracd-auto-patchelf-hook/nix-support/setup-hook: line 213: echo: write error: Broken pipe
/nix/store/71d65fplq44y9yn2fvkpn2d3hrszracd-auto-patchelf-hook/nix-support/setup-hook: line 210: echo: write error: Broken pipe
searching for dependencies of /nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121/share/zoom-us/zopen
  libQt5Widgets.so.5 -> found: /nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib/libQt5Widgets.so.5
  libQt5Gui.so.5 -> found: /nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib/libQt5Gui.so.5
  libQt5Core.so.5 -> found: /nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib/libQt5Core.so.5
  libGL.so.1 -> found: /nix/store/f2j6cvbzys5a3hr4h6266wmdwvsdk6jp-libGL-1.0.0/lib/libGL.so.1
  libstdc++.so.6 -> found: /nix/store/zma4brilgnwffh3qm8n9215frfj0n10g-gcc-7.4.0-lib/lib/../lib64/libstdc++.so.6
setting RPATH to: /nix/store/lgpwsa2vy78nipc37bpsl38nha992mr9-libpulseaudio-12.2/lib:/nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib:/nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib:/nix/store/ydkvwzfq5qjgcs9zj1msrkvxhyqwggcg-qtbase-5.9.7/lib:/nix/store/f2j6cvbzys5a3hr4h6266wmdwvsdk6jp-libGL-1.0.0/lib:/nix/store/zma4brilgnwffh3qm8n9215frfj0n10g-gcc-7.4.0-lib/lib/../lib64
@nix { "action": "setPhase", "phase": "postPatchMkspecs" }
postPatchMkspecs
```
