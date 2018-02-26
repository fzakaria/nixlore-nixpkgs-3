From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.8 -> 1.1.9
Date: Mon, 26 Feb 2018 07:15:15 +0000
Message-ID: <35649.c368410412@nixpkgs.nixlore.dev>
In-Reply-To: <35649@nixpkgs.nixlore.dev>
References: <35649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35649#issuecomment-368410412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35649&attempt_id=eb83a151-8a33-45ec-8acb-d9067e886000)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3vp2gi0b9lcmli38ppbhg7mywpacy8yg-fluidsynth-1.1.9
shrinking /nix/store/3vp2gi0b9lcmli38ppbhg7mywpacy8yg-fluidsynth-1.1.9/bin/fluidsynth
shrinking /nix/store/3vp2gi0b9lcmli38ppbhg7mywpacy8yg-fluidsynth-1.1.9/lib64/libfluidsynth.so.1.7.0
gzipping man pages under /nix/store/3vp2gi0b9lcmli38ppbhg7mywpacy8yg-fluidsynth-1.1.9/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3vp2gi0b9lcmli38ppbhg7mywpacy8yg-fluidsynth-1.1.9/lib64  /nix/store/3vp2gi0b9lcmli38ppbhg7mywpacy8yg-fluidsynth-1.1.9/bin
patching script interpreter paths in /nix/store/3vp2gi0b9lcmli38ppbhg7mywpacy8yg-fluidsynth-1.1.9
checking for references to /build in /nix/store/3vp2gi0b9lcmli38ppbhg7mywpacy8yg-fluidsynth-1.1.9...
moving /nix/store/3vp2gi0b9lcmli38ppbhg7mywpacy8yg-fluidsynth-1.1.9/lib64/* to /nix/store/3vp2gi0b9lcmli38ppbhg7mywpacy8yg-fluidsynth-1.1.9/lib
/nix/store/3vp2gi0b9lcmli38ppbhg7mywpacy8yg-fluidsynth-1.1.9
```
