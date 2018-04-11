From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fox_1_6: 1.6.56 -> 1.6.57
Date: Wed, 11 Apr 2018 07:03:48 +0000
Message-ID: <38730.c380348929@nixpkgs.nixlore.dev>
In-Reply-To: <38730@nixpkgs.nixlore.dev>
References: <38730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38730#issuecomment-380348929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38730&attempt_id=dc1eea0f-992b-4f3f-b8c3-f2056b0e2c99)

Attempted: fox_1_6

Partial log (click to expand)
```
shrinking /nix/store/0d83j376zvh006b5slmgdx86bcm3dxkm-fox-1.6.57/bin/calculator
shrinking /nix/store/0d83j376zvh006b5slmgdx86bcm3dxkm-fox-1.6.57/lib/libFOX-1.6.so.0.0.57
shrinking /nix/store/0d83j376zvh006b5slmgdx86bcm3dxkm-fox-1.6.57/lib/libCHART-1.6.so.0.0.57
gzipping man pages under /nix/store/0d83j376zvh006b5slmgdx86bcm3dxkm-fox-1.6.57/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0d83j376zvh006b5slmgdx86bcm3dxkm-fox-1.6.57/lib  /nix/store/0d83j376zvh006b5slmgdx86bcm3dxkm-fox-1.6.57/bin
patching script interpreter paths in /nix/store/0d83j376zvh006b5slmgdx86bcm3dxkm-fox-1.6.57
/nix/store/0d83j376zvh006b5slmgdx86bcm3dxkm-fox-1.6.57/bin/fox-config: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-fox-1.6.57.drv-0 in /nix/store/0d83j376zvh006b5slmgdx86bcm3dxkm-fox-1.6.57...
/nix/store/0d83j376zvh006b5slmgdx86bcm3dxkm-fox-1.6.57
```
