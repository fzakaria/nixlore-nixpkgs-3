From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dde-daemon: init at 3.2.24.7
Date: Tue, 23 Oct 2018 00:41:22 +0000
Message-ID: <48839.c432041343@nixpkgs.nixlore.dev>
In-Reply-To: <48839@nixpkgs.nixlore.dev>
References: <48839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48839#issuecomment-432041343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48839&attempt_id=549710d8-f37b-4178-8e78-635edc5354c9)

Attempted: deepin.dbus-factory, deepin.go-dbus-factory, deepin.go-lib, deepin.dde-daemon

Partial log (click to expand)
```
shrinking /nix/store/ihq6l9grxqyx71bv1m2xdbrjidq8ll98-dde-daemon-3.2.24.7/lib/deepin-daemon/dde-authority
shrinking /nix/store/ihq6l9grxqyx71bv1m2xdbrjidq8ll98-dde-daemon-3.2.24.7/lib/deepin-daemon/backlight_helper
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ihq6l9grxqyx71bv1m2xdbrjidq8ll98-dde-daemon-3.2.24.7/lib
patching script interpreter paths in /nix/store/ihq6l9grxqyx71bv1m2xdbrjidq8ll98-dde-daemon-3.2.24.7
checking for references to /build in /nix/store/ihq6l9grxqyx71bv1m2xdbrjidq8ll98-dde-daemon-3.2.24.7...
/nix/store/3m15m24rbv0idx37cv3hj0il1ki3d28w-dbus-factory-3.1.17
/nix/store/nwqhsc74z0jippgizy3mrmlifps39xxy-go-dbus-factory-0.0.7.1
/nix/store/w7n44n7rpddcy45fg6mslk8vvh6s947z-go-lib-1.2.16.3
/nix/store/ihq6l9grxqyx71bv1m2xdbrjidq8ll98-dde-daemon-3.2.24.7
```
