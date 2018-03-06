From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: fix pulseaudio references; fix SDL expressions
Date: Tue, 06 Mar 2018 15:30:02 +0000
Message-ID: <36377.c370819380@nixpkgs.nixlore.dev>
In-Reply-To: <36377@nixpkgs.nixlore.dev>
References: <36377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36377#issuecomment-370819380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36377&attempt_id=ac02f01b-912e-4751-ab83-fa75293d5e0d)

Partial log (click to expand)
```
checking for references to /build in /nix/store/daijpnf7hpc6309lghxj3926vq4a08vm-SDL-1.2.15...
shrinking RPATHs of ELF executables and libraries in /nix/store/yfaxm5a645z9cbjsz23rx0jr4k4pywax-SDL-1.2.15-dev
gzipping man pages under /nix/store/yfaxm5a645z9cbjsz23rx0jr4k4pywax-SDL-1.2.15-dev/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yfaxm5a645z9cbjsz23rx0jr4k4pywax-SDL-1.2.15-dev/lib  /nix/store/yfaxm5a645z9cbjsz23rx0jr4k4pywax-SDL-1.2.15-dev/bin
patching script interpreter paths in /nix/store/yfaxm5a645z9cbjsz23rx0jr4k4pywax-SDL-1.2.15-dev
/nix/store/yfaxm5a645z9cbjsz23rx0jr4k4pywax-SDL-1.2.15-dev/bin/sdl-config: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/yfaxm5a645z9cbjsz23rx0jr4k4pywax-SDL-1.2.15-dev...
/nix/store/daijpnf7hpc6309lghxj3926vq4a08vm-SDL-1.2.15
/nix/store/vc918w77m3l6fdz2lakvkfxrscjkgd3z-SDL2-2.0.7
```
