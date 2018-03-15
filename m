From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 1.9.2 -> 2.0.0
Date: Thu, 15 Mar 2018 18:48:31 +0000
Message-ID: <37136.c373484082@nixpkgs.nixlore.dev>
In-Reply-To: <37136@nixpkgs.nixlore.dev>
References: <37136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37136#issuecomment-373484082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37136&attempt_id=7a0607ec-98d8-4e13-a6bd-c1efd4b782f8)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/rfdns50324nz4xxzbrknr2im7mcvb17v-urh-2.0.0/lib/python3.6/site-packages/urh/cythonext/signalFunctions.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/rfdns50324nz4xxzbrknr2im7mcvb17v-urh-2.0.0/lib/python3.6/site-packages/urh/cythonext/util.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/rfdns50324nz4xxzbrknr2im7mcvb17v-urh-2.0.0/lib/python3.6/site-packages/urh/dev/native/lib/hackrf.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/rfdns50324nz4xxzbrknr2im7mcvb17v-urh-2.0.0/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr_fallback.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rfdns50324nz4xxzbrknr2im7mcvb17v-urh-2.0.0/lib  /nix/store/rfdns50324nz4xxzbrknr2im7mcvb17v-urh-2.0.0/bin
patching script interpreter paths in /nix/store/rfdns50324nz4xxzbrknr2im7mcvb17v-urh-2.0.0
checking for references to /build in /nix/store/rfdns50324nz4xxzbrknr2im7mcvb17v-urh-2.0.0...
wrapping `/nix/store/rfdns50324nz4xxzbrknr2im7mcvb17v-urh-2.0.0/bin/urh'...
/nix/store/rfdns50324nz4xxzbrknr2im7mcvb17v-urh-2.0.0
```
