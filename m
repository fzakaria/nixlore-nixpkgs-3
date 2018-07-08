From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulseaudio:_11.1_=E2=86=92_12.2?=
Date: Sun, 08 Jul 2018 03:42:29 +0000
Message-ID: <43160.c403259905@nixpkgs.nixlore.dev>
In-Reply-To: <43160@nixpkgs.nixlore.dev>
References: <43160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43160#issuecomment-403259905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43160&attempt_id=9a2ecfed-3f21-479c-8341-068405b6f017)

Attempted: paprefs, pulseaudio

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/90j4a7j8w192iah462yav3hxfd8ayc5h-paprefs-unstable-2018-05-01/bin/paprefs
shrinking RPATHs of ELF executables and libraries in /nix/store/90j4a7j8w192iah462yav3hxfd8ayc5h-paprefs-unstable-2018-05-01
shrinking /nix/store/90j4a7j8w192iah462yav3hxfd8ayc5h-paprefs-unstable-2018-05-01/bin/.paprefs-wrapped
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/90j4a7j8w192iah462yav3hxfd8ayc5h-paprefs-unstable-2018-05-01/bin
patching script interpreter paths in /nix/store/90j4a7j8w192iah462yav3hxfd8ayc5h-paprefs-unstable-2018-05-01
checking for references to /build in /nix/store/90j4a7j8w192iah462yav3hxfd8ayc5h-paprefs-unstable-2018-05-01...
/nix/store/90j4a7j8w192iah462yav3hxfd8ayc5h-paprefs-unstable-2018-05-01
/nix/store/13j86hxcvb7c1pwwypi5jjqfqfr1bi6a-pulseaudio-12.0
```
