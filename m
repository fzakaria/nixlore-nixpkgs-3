From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Mon, 05 Feb 2018 13:37:54 +0000
Message-ID: <34477.c363086687@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-363086687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34477&attempt_id=0e50548b-2aa3-4f46-ad9a-f1d27f8b0501)

Partial log (click to expand)
```
cannot build derivation '/nix/store/c4zk3vlpnw0dcw5439dxhaz6rypzrlrj-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/6myagpzjvwhdd30ddvan391h848gr1pa-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/22zcmi16la6dj0rxl8sy8908dahd561c-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/d154srfcqb9qfs5p8c3fjxhc5xp961v2-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/jizm0c82ipca4b3dzv81fclv3v2l7bm3-apple-framework-AudioUnit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/c361zbhc69k75riw3vw48mkak7bg0hdk-apple-framework-AudioToolbox.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/yvvmxbzlplab68n63jhi6zbd0shpfrv2-apple-framework-AppKit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1g0jf4mwm0wvflmi32j8fxxa5nzwzf2j-apple-framework-Cocoa.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/d2wkyap93zb0rr04sxind5nhj001m3g2-vim-8.0.1451.drv': 7 dependencies couldn't be built
error: build of '/nix/store/d2wkyap93zb0rr04sxind5nhj001m3g2-vim-8.0.1451.drv', '/nix/store/inwkjcdxw1rfbmi1dajf4pzh28k6yshk-ncurses-6.1.drv' failed
```
