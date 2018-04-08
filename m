From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: 1.1.5 -> 1.1.6
Date: Sun, 08 Apr 2018 03:35:05 +0000
Message-ID: <38591.c379517247@nixpkgs.nixlore.dev>
In-Reply-To: <38591@nixpkgs.nixlore.dev>
References: <38591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38591#issuecomment-379517247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38591&attempt_id=40df6422-27c6-482c-82a6-74a63fc06c73)

Attempted: alsaLib

Partial log (click to expand)
```
shrinking /nix/store/r62dkvkjqmq93rmh4g95mpps5rppxhi6-alsa-lib-1.1.6/lib/libasound.so.2.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r62dkvkjqmq93rmh4g95mpps5rppxhi6-alsa-lib-1.1.6/lib  /nix/store/r62dkvkjqmq93rmh4g95mpps5rppxhi6-alsa-lib-1.1.6/bin
patching script interpreter paths in /nix/store/r62dkvkjqmq93rmh4g95mpps5rppxhi6-alsa-lib-1.1.6
checking for references to /build in /nix/store/r62dkvkjqmq93rmh4g95mpps5rppxhi6-alsa-lib-1.1.6...
shrinking RPATHs of ELF executables and libraries in /nix/store/n2b4xx7353pff8in5wm6sqmganrdldpg-alsa-lib-1.1.6-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n2b4xx7353pff8in5wm6sqmganrdldpg-alsa-lib-1.1.6-dev/lib
patching script interpreter paths in /nix/store/n2b4xx7353pff8in5wm6sqmganrdldpg-alsa-lib-1.1.6-dev
checking for references to /build in /nix/store/n2b4xx7353pff8in5wm6sqmganrdldpg-alsa-lib-1.1.6-dev...
```
