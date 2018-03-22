From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuck: fix darwin build
Date: Thu, 22 Mar 2018 16:53:46 +0000
Message-ID: <37246.c375378600@nixpkgs.nixlore.dev>
In-Reply-To: <37246@nixpkgs.nixlore.dev>
References: <37246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37246#issuecomment-375378600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37246&attempt_id=82d5c849-b494-47df-8783-fd82ea7de912)

Attempted: chuck

Partial log (click to expand)
```
cannot build derivation '/nix/store/4cxhqybi68s020893qf9i83005wdrr05-apple-framework-CoreVideo.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/l0ym2m2z5svhp1yaf4dw3r256f42ljld-apple-framework-Foundation.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/x450qf5d6z8000l775s6ry0r7l92bkpv-apple-framework-QuartzCore.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/vhzfh7yd8k9as588d5ix37qy0srr62fz-apple-framework-Carbon.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/px5faprq5r8lkhpiaxsw44y3cf85r1h5-apple-framework-AudioUnit.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/qfld396xsa5j2ss7miwkxpipgyzwxfmz-apple-framework-AudioToolbox.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/afk5g0cdhya8v4z49dbchpw059hdzddy-apple-framework-AppKit.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bzw81248wnp1mgp7kf8g1rpdl9l9515y-libsndfile-1.0.28.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/c0295s606qcprp7wxvz0fq043blz0pgy-chuck-1.3.5.2.drv': 11 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/c0295s606qcprp7wxvz0fq043blz0pgy-chuck-1.3.5.2.drv' failed
```
