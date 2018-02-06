From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 1.1 -> 1.4
Date: Tue, 06 Feb 2018 05:38:30 +0000
Message-ID: <34649.c363316533@nixpkgs.nixlore.dev>
In-Reply-To: <34649@nixpkgs.nixlore.dev>
References: <34649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34649#issuecomment-363316533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34649&attempt_id=none)

Partial log (click to expand)
```
    udevadm control --reload-rules

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jf3d5ryh2qk12q3c8f256lamfpvfxs2d-autorandr-1.4
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jf3d5ryh2qk12q3c8f256lamfpvfxs2d-autorandr-1.4/lib  /nix/store/jf3d5ryh2qk12q3c8f256lamfpvfxs2d-autorandr-1.4/bin 
patching script interpreter paths in /nix/store/jf3d5ryh2qk12q3c8f256lamfpvfxs2d-autorandr-1.4
/nix/store/jf3d5ryh2qk12q3c8f256lamfpvfxs2d-autorandr-1.4/bin/autorandr: interpreter directive changed from "/usr/bin/env python" to "/nix/store/87wc186a9xq5y6yxvar6f2sm5cbqzpzr-python3-3.6.4/bin/python"
checking for references to /tmp/nix-build-autorandr-1.4.drv-0 in /nix/store/jf3d5ryh2qk12q3c8f256lamfpvfxs2d-autorandr-1.4...
/nix/store/jf3d5ryh2qk12q3c8f256lamfpvfxs2d-autorandr-1.4
```
