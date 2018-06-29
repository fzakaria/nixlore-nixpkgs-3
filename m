From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable parallel building for rtaudio and rtmidi
Date: Fri, 29 Jun 2018 23:16:10 +0000
Message-ID: <42678.c401496342@nixpkgs.nixlore.dev>
In-Reply-To: <42678@nixpkgs.nixlore.dev>
References: <42678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42678#issuecomment-401496342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42678&attempt_id=fdfa2ba4-b520-466a-b9d5-c40f7e09ac5d)

Attempted: rtaudio, rtmidi

The following builds were skipped because they don't evaluate on x86_64-linux: i-score

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/643hqi2bfm5z3shrwsf49yl1d82p0s0q-rtaudio-5.0.0
shrinking /nix/store/643hqi2bfm5z3shrwsf49yl1d82p0s0q-rtaudio-5.0.0/lib/librtaudio.so.6.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/643hqi2bfm5z3shrwsf49yl1d82p0s0q-rtaudio-5.0.0/lib
patching script interpreter paths in /nix/store/643hqi2bfm5z3shrwsf49yl1d82p0s0q-rtaudio-5.0.0
checking for references to /build in /nix/store/643hqi2bfm5z3shrwsf49yl1d82p0s0q-rtaudio-5.0.0...
/nix/store/643hqi2bfm5z3shrwsf49yl1d82p0s0q-rtaudio-5.0.0
/nix/store/wrbh4jyam8vkzds7kzapv64ndj1indgb-rtmidi-2.1.1
```
