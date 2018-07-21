From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost167: Add lockfree next_prior patch
Date: Sat, 21 Jul 2018 06:17:49 +0000
Message-ID: <43313.c406774004@nixpkgs.nixlore.dev>
In-Reply-To: <43313@nixpkgs.nixlore.dev>
References: <43313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43313#issuecomment-406774004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43313&attempt_id=851221b7-d621-4c2d-87d8-b78a62e9164b)

Attempted: mpd

Partial log (click to expand)
```
cannot build derivation '/nix/store/038ccqndard5p6z484qq4m2an9w6yn7y-apple-framework-CoreMedia.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/c28rcv0200gim0maa86z6gchc1mkxvp5-libass-0.14.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/9ypisy6lzxf0fbsh3hlzb8wycw73cqi4-libsndfile-1.0.28.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/88qyip1mhrqaa1z54j4r9kqdwbdr5f07-apple-framework-Cocoa.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cjca87v2f6hvg4mz9c4mybxx5q0pk4fv-fluidsynth-1.1.10.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/hlyc559dmzyl6xynkq0g8r6vzw3ikldg-libsamplerate-0.1.9.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/qvsj0kxl4g0plvraxiq3x660jrmm0bvb-SDL2-2.0.8.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/7asknq6f3mdzwd2is1cqfhb1pmfaabxm-ffmpeg-3.4.3.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/1rfghxhcfpq6frmnkfp84y7fi1693q17-mpd-0.20.20.drv': 29 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1rfghxhcfpq6frmnkfp84y7fi1693q17-mpd-0.20.20.drv' failed
```
