From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yquake2: init at 7.20
Date: Thu, 12 Apr 2018 18:54:53 +0000
Message-ID: <38864.c380909148@nixpkgs.nixlore.dev>
In-Reply-To: <38864@nixpkgs.nixlore.dev>
References: <38864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38864#issuecomment-380909148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38864&attempt_id=99a1fe74-271f-4bd0-ac2c-8ad3d71112e5)

Attempted: yquake2

The following builds were skipped because they don't evaluate on x86_64-linux: yquake2-ctf, yquake2-ground-zero, yquake2-the-reckoning, yquake2-all-games

Partial log (click to expand)
```
shrinking /nix/store/id82a5709nmcc74jpk97riv2gwj6adbj-yquake2-7.20/lib/yquake2/baseq2/game.so
shrinking /nix/store/id82a5709nmcc74jpk97riv2gwj6adbj-yquake2-7.20/lib/yquake2/ref_soft.so
shrinking /nix/store/id82a5709nmcc74jpk97riv2gwj6adbj-yquake2-7.20/lib/yquake2/quake2
shrinking /nix/store/id82a5709nmcc74jpk97riv2gwj6adbj-yquake2-7.20/lib/yquake2/ref_gl1.so
shrinking /nix/store/id82a5709nmcc74jpk97riv2gwj6adbj-yquake2-7.20/lib/yquake2/q2ded
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/id82a5709nmcc74jpk97riv2gwj6adbj-yquake2-7.20/lib  /nix/store/id82a5709nmcc74jpk97riv2gwj6adbj-yquake2-7.20/bin
patching script interpreter paths in /nix/store/id82a5709nmcc74jpk97riv2gwj6adbj-yquake2-7.20
checking for references to /tmp/nix-build-yquake2-7.20.drv-0 in /nix/store/id82a5709nmcc74jpk97riv2gwj6adbj-yquake2-7.20...
/nix/store/id82a5709nmcc74jpk97riv2gwj6adbj-yquake2-7.20
```
