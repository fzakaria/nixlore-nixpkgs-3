From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate-screensaver: 1.20.1 -> 1.21.0
Date: Mon, 06 Aug 2018 21:47:31 +0000
Message-ID: <44572.c410863364@nixpkgs.nixlore.dev>
In-Reply-To: <44572@nixpkgs.nixlore.dev>
References: <44572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44572#issuecomment-410863364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44572&attempt_id=b5507304-321f-494c-b764-ea97b9f892b4)

Attempted: mate.mate-screensaver

Partial log (click to expand)
```
    Finished release [optimized] target(s) in 363.82 secs
Assembling stage1 compiler (aarch64-unknown-linux-gnu)
Building stage1 std artifacts (aarch64-unknown-linux-gnu -> aarch64-unknown-linux-gnu)
building of '/nix/store/nzxz2hn6ssvanp1v6ayprfbprlvx1sf3-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/746np0zvbhpa2sr6vkkkpnwsgb9dxdga-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q28r339dz25l1mmw8rfbkz1ldcczwzmj-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y3j81m2w0m8ziyz6c0an81icgrxfxh31-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3v6q3qylgh51cd3nd4i6v8drzms0g241-mate-desktop-1.21.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sg5q9xp0jwfs82vwrnnqqyi46szq8knf-mate-screensaver-1.21.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/sg5q9xp0jwfs82vwrnnqqyi46szq8knf-mate-screensaver-1.21.0.drv' failed
```
