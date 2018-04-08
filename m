From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 1.4 -> 1.5
Date: Sun, 08 Apr 2018 07:15:34 +0000
Message-ID: <38604.c379526953@nixpkgs.nixlore.dev>
In-Reply-To: <38604@nixpkgs.nixlore.dev>
References: <38604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38604#issuecomment-379526953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38604&attempt_id=d3ac380e-caf6-4010-9f37-ed2e8aa4ad81)

Attempted: autorandr

Partial log (click to expand)
```
    udevadm control --reload-rules

/nix/store/vjiasvrsgwrpyqcy437jjk56r62m7w4c-autorandr-1.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vjiasvrsgwrpyqcy437jjk56r62m7w4c-autorandr-1.5
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vjiasvrsgwrpyqcy437jjk56r62m7w4c-autorandr-1.5/lib  /nix/store/vjiasvrsgwrpyqcy437jjk56r62m7w4c-autorandr-1.5/bin
patching script interpreter paths in /nix/store/vjiasvrsgwrpyqcy437jjk56r62m7w4c-autorandr-1.5
/nix/store/vjiasvrsgwrpyqcy437jjk56r62m7w4c-autorandr-1.5/bin/autorandr: interpreter directive changed from "/usr/bin/env python" to "/nix/store/azw9ys2m2fpfzf730xjcxja890gpyp58-python3-3.6.4/bin/python"
checking for references to /tmp/nix-build-autorandr-1.5.drv-0 in /nix/store/vjiasvrsgwrpyqcy437jjk56r62m7w4c-autorandr-1.5...
```
