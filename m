From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Sat, 10 Feb 2018 13:22:38 +0000
Message-ID: <34477.c364653114@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-364653114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34477&attempt_id=c6bd3e27-1b5c-4024-99aa-d8ccc1e0791a)

Partial log (click to expand)
```
cannot build derivation '/nix/store/b092g5a5s5mz46bh53viy2jf5h52yc2g-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/pbfa6n5h29jm6hbb10dnc83f4n3xvl4a-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/9dm1ipn3ba8ys66vnla4w0lvksmzjl89-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/i2v5gd5ja2bqy72bd7gsn5lrlf6kqq23-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/a5idd9fa6gzslmi45n518v98wqf86qaz-apple-framework-AudioUnit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/hq1vslnd310qcyfcwx66qdx8yz0y7dkp-apple-framework-AudioToolbox.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/za35mhldm8kqydjsqfzwy2did1nz8x5g-apple-framework-AppKit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/5n57cc6ii8k3kllq1683adpqdrgj177g-apple-framework-Cocoa.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/isy35nhvyis1m1qns54n4h67gk8pzifg-vim-8.0.1451.drv': 7 dependencies couldn't be built
error: build of '/nix/store/i1swkr7hy4gf3l39c7fjlzqnzmkkjqwr-ncurses-6.1.drv', '/nix/store/isy35nhvyis1m1qns54n4h67gk8pzifg-vim-8.0.1451.drv' failed
```
