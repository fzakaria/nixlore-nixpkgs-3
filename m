From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libetpan: 1.6 -> 1.8
Date: Thu, 08 Mar 2018 05:10:49 +0000
Message-ID: <36488.c371380863@nixpkgs.nixlore.dev>
In-Reply-To: <36488@nixpkgs.nixlore.dev>
References: <36488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36488#issuecomment-371380863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36488&attempt_id=4b35f49f-96bf-4106-a335-21e0ab6528c0)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c2pgns63qw5r9crvcmqqvxqkhwlwybi4-claws-mail-3.16.0/lib  /nix/store/c2pgns63qw5r9crvcmqqvxqkhwlwybi4-claws-mail-3.16.0/bin 
patching script interpreter paths in /nix/store/c2pgns63qw5r9crvcmqqvxqkhwlwybi4-claws-mail-3.16.0
checking for references to /tmp/nix-build-claws-mail-3.16.0.drv-0 in /nix/store/c2pgns63qw5r9crvcmqqvxqkhwlwybi4-claws-mail-3.16.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/g5m3m8jybfifyrnhvq634wm36r16c7zg-claws-mail-3.16.0-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5m3m8jybfifyrnhvq634wm36r16c7zg-claws-mail-3.16.0-dev/lib 
patching script interpreter paths in /nix/store/g5m3m8jybfifyrnhvq634wm36r16c7zg-claws-mail-3.16.0-dev
checking for references to /tmp/nix-build-claws-mail-3.16.0.drv-0 in /nix/store/g5m3m8jybfifyrnhvq634wm36r16c7zg-claws-mail-3.16.0-dev...
error: build of ‘/nix/store/j6igd44y0qzdzxa7lgb8lgkq29cxxy5v-mailcore2-0.5.1.drv’ failed
```
