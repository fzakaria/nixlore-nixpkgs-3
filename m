From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libSM: 1.2.2 -> 1.2.3
Date: Sun, 21 Oct 2018 20:57:24 +0000
Message-ID: <48174.c431703290@nixpkgs.nixlore.dev>
In-Reply-To: <48174@nixpkgs.nixlore.dev>
References: <48174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48174#issuecomment-431703290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48174&attempt_id=68288302-761f-4e94-a82b-b5d44794f1d3)

Attempted: xorg.libSM

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ir5q1d88my5iy694q9hjq1pwm885495p-libSM-1.2.3-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ir5q1d88my5iy694q9hjq1pwm885495p-libSM-1.2.3-dev/lib
patching script interpreter paths in /nix/store/ir5q1d88my5iy694q9hjq1pwm885495p-libSM-1.2.3-dev
checking for references to /build in /nix/store/ir5q1d88my5iy694q9hjq1pwm885495p-libSM-1.2.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/p75yc9r31mmyibjm1nqq0gf9kkwi6qvd-libSM-1.2.3-doc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p75yc9r31mmyibjm1nqq0gf9kkwi6qvd-libSM-1.2.3-doc
checking for references to /build in /nix/store/p75yc9r31mmyibjm1nqq0gf9kkwi6qvd-libSM-1.2.3-doc...
/nix/store/k88g6vx8z4gl6j8g5cdmxn83hk3xwg8v-libSM-1.2.3
```
