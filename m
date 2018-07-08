From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulseaudio:_11.1_=E2=86=92_12.2?=
Date: Sun, 08 Jul 2018 01:34:42 +0000
Message-ID: <43160.c403254929@nixpkgs.nixlore.dev>
In-Reply-To: <43160@nixpkgs.nixlore.dev>
References: <43160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43160#issuecomment-403254929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43160&attempt_id=65f31e9b-b55b-4cbb-be3a-c3bdd8ea6c4d)

Attempted: pulseaudio

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/13j86hxcvb7c1pwwypi5jjqfqfr1bi6a-pulseaudio-12.0
/nix/store/13j86hxcvb7c1pwwypi5jjqfqfr1bi6a-pulseaudio-12.0/bin/padsp: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/13j86hxcvb7c1pwwypi5jjqfqfr1bi6a-pulseaudio-12.0/bin/esdcompat: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/13j86hxcvb7c1pwwypi5jjqfqfr1bi6a-pulseaudio-12.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/ffxiv136f0snahkv04q8y8dclhpg7rqz-pulseaudio-12.0-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ffxiv136f0snahkv04q8y8dclhpg7rqz-pulseaudio-12.0-dev/lib
patching script interpreter paths in /nix/store/ffxiv136f0snahkv04q8y8dclhpg7rqz-pulseaudio-12.0-dev
checking for references to /build in /nix/store/ffxiv136f0snahkv04q8y8dclhpg7rqz-pulseaudio-12.0-dev...
/nix/store/13j86hxcvb7c1pwwypi5jjqfqfr1bi6a-pulseaudio-12.0
```
