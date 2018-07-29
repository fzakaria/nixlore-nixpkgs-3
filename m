From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulseaudio:_11.1_=E2=86=92_12.2?=
Date: Sun, 29 Jul 2018 22:00:17 +0000
Message-ID: <43160.c408708922@nixpkgs.nixlore.dev>
In-Reply-To: <43160@nixpkgs.nixlore.dev>
References: <43160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43160#issuecomment-408708922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43160&attempt_id=c68dd363-4c19-42a0-be61-b4d0ec7c6fb9)

Attempted: paprefs, pulseaudio

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/nrcjqgya65alwq921cxswzj8wmrcd2rv-pulseaudio-12.2
/nix/store/nrcjqgya65alwq921cxswzj8wmrcd2rv-pulseaudio-12.2/bin/padsp: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/nrcjqgya65alwq921cxswzj8wmrcd2rv-pulseaudio-12.2/bin/esdcompat: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nrcjqgya65alwq921cxswzj8wmrcd2rv-pulseaudio-12.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/5kd3dlnc0l6h3iwvid7i87s56rkmb1n8-pulseaudio-12.2-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5kd3dlnc0l6h3iwvid7i87s56rkmb1n8-pulseaudio-12.2-dev/lib
patching script interpreter paths in /nix/store/5kd3dlnc0l6h3iwvid7i87s56rkmb1n8-pulseaudio-12.2-dev
checking for references to /build in /nix/store/5kd3dlnc0l6h3iwvid7i87s56rkmb1n8-pulseaudio-12.2-dev...
error: build of '/nix/store/vbpnd1859wnwgnz72ykvnc7d5826xrwq-paprefs-1.0.drv' failed
```
