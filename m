From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodbus: 3.0.6 -> 3.1.4
Date: Tue, 27 Feb 2018 05:48:04 +0000
Message-ID: <35787.c368755231@nixpkgs.nixlore.dev>
In-Reply-To: <35787@nixpkgs.nixlore.dev>
References: <35787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35787#issuecomment-368755231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35787&attempt_id=244e030e-be8c-48b5-a7fb-41179d81b5e6)

Partial log (click to expand)
```
 /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/mkdir -p '/nix/store/cllrhccg4a6va2ac33y7r50bz7ihiyf1-libmodbus-3.1.4/lib/pkgconfig'
 /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/install -c -m 644 libmodbus.pc '/nix/store/cllrhccg4a6va2ac33y7r50bz7ihiyf1-libmodbus-3.1.4/lib/pkgconfig'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cllrhccg4a6va2ac33y7r50bz7ihiyf1-libmodbus-3.1.4
shrinking /nix/store/cllrhccg4a6va2ac33y7r50bz7ihiyf1-libmodbus-3.1.4/lib/libmodbus.so.5.1.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cllrhccg4a6va2ac33y7r50bz7ihiyf1-libmodbus-3.1.4/lib 
patching script interpreter paths in /nix/store/cllrhccg4a6va2ac33y7r50bz7ihiyf1-libmodbus-3.1.4
checking for references to /tmp/nix-build-libmodbus-3.1.4.drv-0 in /nix/store/cllrhccg4a6va2ac33y7r50bz7ihiyf1-libmodbus-3.1.4...
/nix/store/cllrhccg4a6va2ac33y7r50bz7ihiyf1-libmodbus-3.1.4
```
