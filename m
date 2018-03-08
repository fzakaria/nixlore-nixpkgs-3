From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmtp: 1.3.10 -> 1.3.11
Date: Thu, 08 Mar 2018 19:53:40 +0000
Message-ID: <36554.c371604230@nixpkgs.nixlore.dev>
In-Reply-To: <36554@nixpkgs.nixlore.dev>
References: <36554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36554#issuecomment-371604230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36554&attempt_id=30dcb2ba-11b0-44a3-8e15-cca44952995f)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/vp2b9ma8j6h3nyq2l9jbqfv2dvd8j1x4-gmtp-1.3.11/bin/gmtp
shrinking RPATHs of ELF executables and libraries in /nix/store/vp2b9ma8j6h3nyq2l9jbqfv2dvd8j1x4-gmtp-1.3.11
shrinking /nix/store/vp2b9ma8j6h3nyq2l9jbqfv2dvd8j1x4-gmtp-1.3.11/bin/.gmtp-wrapped
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vp2b9ma8j6h3nyq2l9jbqfv2dvd8j1x4-gmtp-1.3.11/bin
patching script interpreter paths in /nix/store/vp2b9ma8j6h3nyq2l9jbqfv2dvd8j1x4-gmtp-1.3.11
checking for references to /build in /nix/store/vp2b9ma8j6h3nyq2l9jbqfv2dvd8j1x4-gmtp-1.3.11...
/nix/store/vp2b9ma8j6h3nyq2l9jbqfv2dvd8j1x4-gmtp-1.3.11
```
