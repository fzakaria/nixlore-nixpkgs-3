From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.6.1 -> 1.7.0
Date: Fri, 23 Mar 2018 10:20:19 +0000
Message-ID: <37668.c375607648@nixpkgs.nixlore.dev>
In-Reply-To: <37668@nixpkgs.nixlore.dev>
References: <37668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37668#issuecomment-375607648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37668&attempt_id=6fc5a58b-7266-4189-a51c-acbdf430f5e5)

Attempted: ffmpeg

Partial log (click to expand)
```
cannot build derivation '/nix/store/rrb73qhkvck4r6548rgmvf1faypc1l25-soxr-0.1.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/d76w2ih9wn3y2x42mwj3ljyv99f6i0aq-x265-2.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9ysqw2j2ic9nzhgc1la59hds743bip73-libxkbcommon-0.8.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/477prh6az05p4p8s54pxcd2s1mphnb1l-mesa-noglu-17.3.6.drv': 33 dependencies couldn't be built
cannot build derivation '/nix/store/vpw4l5pdvggfn350lcdv7xcwzb3gyw6i-SDL2-2.0.8.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/sc0prpcc5fngyqlyfbsjbqmy8pgga9kx-cairo-1.14.10.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/akxfsmr3i3sf0s7mcfa8l2n3dqg3pwbd-harfbuzz-1.7.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/n2zzwhsnddg2s77lwvj6dfnvz7mkzp98-libass-0.14.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/hxilmyd9bdvajyc18ii3zvvbjqk19ifh-ffmpeg-3.4.2.drv': 28 dependencies couldn't be built
error: build of '/nix/store/hxilmyd9bdvajyc18ii3zvvbjqk19ifh-ffmpeg-3.4.2.drv' failed
```
