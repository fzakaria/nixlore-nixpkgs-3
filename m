From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: {upgrade,drop} GStreamer 0.10 dependency
Date: Fri, 04 May 2018 19:21:10 +0000
Message-ID: <39985.c386706479@nixpkgs.nixlore.dev>
In-Reply-To: <39985@nixpkgs.nixlore.dev>
References: <39985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39985#issuecomment-386706479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39985&attempt_id=b9cde5b0-9a39-4923-a7ea-4b28274096b2)

Attempted: libcanberra, opencv

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/x9ykl88b1dm2zbdhr1d6c2g36hx6fldd-opencv-2.4.13/lib  /nix/store/x9ykl88b1dm2zbdhr1d6c2g36hx6fldd-opencv-2.4.13/bin
patching script interpreter paths in /nix/store/x9ykl88b1dm2zbdhr1d6c2g36hx6fldd-opencv-2.4.13
checking for references to /build in /nix/store/x9ykl88b1dm2zbdhr1d6c2g36hx6fldd-opencv-2.4.13...
shrinking RPATHs of ELF executables and libraries in /nix/store/hb011ziqnrki1fbdr82mli3y74xng9km-opencv-2.4.13-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hb011ziqnrki1fbdr82mli3y74xng9km-opencv-2.4.13-dev/lib
patching script interpreter paths in /nix/store/hb011ziqnrki1fbdr82mli3y74xng9km-opencv-2.4.13-dev
checking for references to /build in /nix/store/hb011ziqnrki1fbdr82mli3y74xng9km-opencv-2.4.13-dev...
/nix/store/6vamk4695gv5s030rxvnwzza9r2gdkj0-libcanberra-0.30
/nix/store/x9ykl88b1dm2zbdhr1d6c2g36hx6fldd-opencv-2.4.13
```
