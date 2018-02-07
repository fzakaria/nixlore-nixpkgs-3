From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [17.09] mpv: fix CVE-2018-6460
Date: Wed, 07 Feb 2018 10:54:54 +0000
Message-ID: <34693.c363732633@nixpkgs.nixlore.dev>
In-Reply-To: <34693@nixpkgs.nixlore.dev>
References: <34693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34693#issuecomment-363732633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34693&attempt_id=9bdb24e2-fecf-4778-ad38-46337f8e57a7)

Partial log (click to expand)
```
checking for references to /build in /nix/store/vy7zjhq087k2gd2s7pdm6hp7j0093rsr-SDL2-2.0.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/213v0myj7y9x25mqcryjm22ylqv128s5-SDL2-2.0.5-dev
stripping (with flags -S) in /nix/store/213v0myj7y9x25mqcryjm22ylqv128s5-SDL2-2.0.5-dev/lib  /nix/store/213v0myj7y9x25mqcryjm22ylqv128s5-SDL2-2.0.5-dev/bin
patching script interpreter paths in /nix/store/213v0myj7y9x25mqcryjm22ylqv128s5-SDL2-2.0.5-dev
/nix/store/213v0myj7y9x25mqcryjm22ylqv128s5-SDL2-2.0.5-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/7b94zsymp6g5rzp2pgwhpkw0idjg52x5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/213v0myj7y9x25mqcryjm22ylqv128s5-SDL2-2.0.5-dev...
cannot build derivation '/nix/store/3kd5mbvl7wqm60nnak8fq2nb92jm0grj-ffmpeg-3.3.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jxwp7px983pv8ghjip3l9r2midzagymh-youtube-dl-2017.10.20.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l0wm4afyiwwzzhqskszyz268ddjk6fdd-mpv-0.27.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/l0wm4afyiwwzzhqskszyz268ddjk6fdd-mpv-0.27.0.drv' failed
```
