From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yquake2: init at 7.20
Date: Sun, 15 Apr 2018 19:07:29 +0000
Message-ID: <38864.c381430196@nixpkgs.nixlore.dev>
In-Reply-To: <38864@nixpkgs.nixlore.dev>
References: <38864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38864#issuecomment-381430196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38864&attempt_id=8ffea2e9-1d17-465b-87c3-3a6743aa7066)

Attempted: yquake2

The following builds were skipped because they don't evaluate on aarch64-linux: yquake2-ctf, yquake2-ground-zero, yquake2-the-reckoning, yquake2-all-games

Partial log (click to expand)
```
shrinking /nix/store/lk3sgdbnq94ix6hyp0jkxs7q11d5d9y0-yquake2-7.20/lib/yquake2/ref_gl3.so
shrinking /nix/store/lk3sgdbnq94ix6hyp0jkxs7q11d5d9y0-yquake2-7.20/lib/yquake2/ref_gl1.so
shrinking /nix/store/lk3sgdbnq94ix6hyp0jkxs7q11d5d9y0-yquake2-7.20/lib/yquake2/quake2
shrinking /nix/store/lk3sgdbnq94ix6hyp0jkxs7q11d5d9y0-yquake2-7.20/lib/yquake2/q2ded
shrinking /nix/store/lk3sgdbnq94ix6hyp0jkxs7q11d5d9y0-yquake2-7.20/lib/yquake2/baseq2/game.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lk3sgdbnq94ix6hyp0jkxs7q11d5d9y0-yquake2-7.20/lib  /nix/store/lk3sgdbnq94ix6hyp0jkxs7q11d5d9y0-yquake2-7.20/bin
patching script interpreter paths in /nix/store/lk3sgdbnq94ix6hyp0jkxs7q11d5d9y0-yquake2-7.20
checking for references to /build in /nix/store/lk3sgdbnq94ix6hyp0jkxs7q11d5d9y0-yquake2-7.20...
/nix/store/lk3sgdbnq94ix6hyp0jkxs7q11d5d9y0-yquake2-7.20
```
