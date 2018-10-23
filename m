From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dde-daemon: init at 3.2.24.7
Date: Tue, 23 Oct 2018 00:44:30 +0000
Message-ID: <48839.c432041955@nixpkgs.nixlore.dev>
In-Reply-To: <48839@nixpkgs.nixlore.dev>
References: <48839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48839#issuecomment-432041955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48839&attempt_id=200c1fb5-3125-4a22-9818-bb2f4a1fa1ef)

Attempted: deepin.dbus-factory, deepin.go-dbus-factory, deepin.go-lib, deepin.dde-daemon

Partial log (click to expand)
```
shrinking /nix/store/3qsxqiz39kwd89g918csbrrxfmy6y53h-dde-daemon-3.2.24.7/lib/deepin-daemon/dde-authority
shrinking /nix/store/3qsxqiz39kwd89g918csbrrxfmy6y53h-dde-daemon-3.2.24.7/lib/deepin-daemon/backlight_helper
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3qsxqiz39kwd89g918csbrrxfmy6y53h-dde-daemon-3.2.24.7/lib
patching script interpreter paths in /nix/store/3qsxqiz39kwd89g918csbrrxfmy6y53h-dde-daemon-3.2.24.7
checking for references to /build in /nix/store/3qsxqiz39kwd89g918csbrrxfmy6y53h-dde-daemon-3.2.24.7...
/nix/store/2674idhvflrssc6hkayl3gdagnzagxpw-dbus-factory-3.1.17
/nix/store/f5zjf533ap2khh18s8ih3bii1nw5q5b7-go-dbus-factory-0.0.7.1
/nix/store/qv12xrw19k9q1303irdjpv6mlqgir32k-go-lib-1.2.16.3
/nix/store/3qsxqiz39kwd89g918csbrrxfmy6y53h-dde-daemon-3.2.24.7
```
