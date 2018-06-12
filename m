From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: do not propagate private dependencies
Date: Tue, 12 Jun 2018 22:20:45 +0000
Message-ID: <41902.c396753165@nixpkgs.nixlore.dev>
In-Reply-To: <41902@nixpkgs.nixlore.dev>
References: <41902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41902#issuecomment-396753165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41902&attempt_id=dd2dc9f4-c6c6-4a19-9bdf-04e65b1530a9)

Attempted: SDL2

Partial log (click to expand)
```
cannot build derivation '/nix/store/z5yfzklsaid2xvix0ws65q5vkzr5wfpa-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/bmfwql66gibdysjk2626r63zbpn5nk7j-apple-framework-AudioUnit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/assp825f2lni4nq5cwh6bsdhvgs38xy9-apple-lib-Xplugin.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/mwrjr30grdvp979lkr8y1ah21nl3qz6z-apple-framework-AudioToolbox.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/8rcw88abkx87s6k4yzsn59hvxmxqarq6-audiofile-0.3.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qxmkyzdc1r1d2850qk5jcaiw3gmdx251-mesa-8.0.5.drv': 27 dependencies couldn't be built
cannot build derivation '/nix/store/n8b99r7s77bcd3liq84v48aygbqbhfnl-apple-framework-AppKit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/klsm0p62s16j00xsqy5c3jzwfyvlib81-apple-framework-Cocoa.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/m3hgv90sr5mx8ridzxd6ic5qxmg8synz-SDL2-2.0.8.drv': 23 dependencies couldn't be built
error: build of '/nix/store/m3hgv90sr5mx8ridzxd6ic5qxmg8synz-SDL2-2.0.8.drv' failed
```
