From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gibo: 1.0.4 -> 1.0.6
Date: Thu, 08 Mar 2018 16:15:39 +0000
Message-ID: <36535.c371536728@nixpkgs.nixlore.dev>
In-Reply-To: <36535@nixpkgs.nixlore.dev>
References: <36535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36535#issuecomment-371536728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36535&attempt_id=bf6e1ac9-3266-4df9-9065-222f14673a4e)

Partial log (click to expand)
```
source root is source
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7261pp9fxdrpr3rxngajp5dyf5i7hjd9-gibo-1.0.6
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7261pp9fxdrpr3rxngajp5dyf5i7hjd9-gibo-1.0.6/bin
patching script interpreter paths in /nix/store/7261pp9fxdrpr3rxngajp5dyf5i7hjd9-gibo-1.0.6
/nix/store/7261pp9fxdrpr3rxngajp5dyf5i7hjd9-gibo-1.0.6/bin/gibo: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/7261pp9fxdrpr3rxngajp5dyf5i7hjd9-gibo-1.0.6...
/nix/store/7261pp9fxdrpr3rxngajp5dyf5i7hjd9-gibo-1.0.6
```
