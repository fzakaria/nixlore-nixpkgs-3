From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulseaudio:_11.1_=E2=86=92_12.2?=
Date: Sun, 29 Jul 2018 22:11:16 +0000
Message-ID: <43160.c408709782@nixpkgs.nixlore.dev>
In-Reply-To: <43160@nixpkgs.nixlore.dev>
References: <43160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43160#issuecomment-408709782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43160&attempt_id=038ed424-de24-48ab-a774-6ecf32c9bb85)

Attempted: paprefs, pulseaudio

Partial log (click to expand)
```
/nix/store/5nk7455m7i7abgyjyamhjdixjh63g0bj-pulseaudio-12.2/bin/start-pulseaudio-x11: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/5nk7455m7i7abgyjyamhjdixjh63g0bj-pulseaudio-12.2/bin/esdcompat: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5nk7455m7i7abgyjyamhjdixjh63g0bj-pulseaudio-12.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/6yvx86s1ic7j52sprga8c6ffv42ffvdd-pulseaudio-12.2-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6yvx86s1ic7j52sprga8c6ffv42ffvdd-pulseaudio-12.2-dev/lib
patching script interpreter paths in /nix/store/6yvx86s1ic7j52sprga8c6ffv42ffvdd-pulseaudio-12.2-dev
checking for references to /build in /nix/store/6yvx86s1ic7j52sprga8c6ffv42ffvdd-pulseaudio-12.2-dev...
cannot build derivation '/nix/store/vbpnd1859wnwgnz72ykvnc7d5826xrwq-paprefs-1.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vbpnd1859wnwgnz72ykvnc7d5826xrwq-paprefs-1.0.drv' failed
```
