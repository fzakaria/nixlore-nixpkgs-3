From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 8.0.1605 -> 8.0.1655
Date: Fri, 30 Mar 2018 17:16:04 +0000
Message-ID: <38126.c377573932@nixpkgs.nixlore.dev>
In-Reply-To: <38126@nixpkgs.nixlore.dev>
References: <38126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38126#issuecomment-377573932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38126&attempt_id=7fcd4784-927d-4f85-8d1d-6f6b84081e6b)

Attempted: vim

Partial log (click to expand)
```
cannot build derivation '/nix/store/wbiwf39c55nwbv89kw91kj40c4bzwy8c-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/q9js7rk2yjryp08ni17h9xgskzljycnw-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/n35gwc3wrdhxh3whk5cmvggm9rk9vcsx-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/98lnkfrm8gsvj2cr279rijf0ai8l9y05-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/hwawz73irpvncz0zfclrcpfkm6ng1npc-apple-framework-AudioUnit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/w43w5rb7jssjkb8h7ibns24q0dlgwsxs-apple-framework-AudioToolbox.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/sgr39ql9a44av5p28n78v7dzvcd1w72y-apple-framework-AppKit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/dijqndahxl05k6cpjimg2cxl0555azrp-apple-framework-Cocoa.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gh5mjr55da6fjiihw8dkzbjc6bfiqg4p-vim-8.0.1655.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gh5mjr55da6fjiihw8dkzbjc6bfiqg4p-vim-8.0.1655.drv' failed
```
