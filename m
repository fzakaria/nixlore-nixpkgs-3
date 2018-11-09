From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencpn: 4.8.4 -> 4.8.8
Date: Fri, 09 Nov 2018 13:46:59 +0000
Message-ID: <50019.c437364027@nixpkgs.nixlore.dev>
In-Reply-To: <50019@nixpkgs.nixlore.dev>
References: <50019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50019#issuecomment-437364027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50019&attempt_id=5b08652c-2f9f-4dff-9667-91879176e967)

Attempted: opencpn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/z7rhwhgy2c4454db7316560ay9zrvc3f-opencpn-4.8.8
shrinking /nix/store/z7rhwhgy2c4454db7316560ay9zrvc3f-opencpn-4.8.8/lib/opencpn/libdashboard_pi.so
shrinking /nix/store/z7rhwhgy2c4454db7316560ay9zrvc3f-opencpn-4.8.8/lib/opencpn/libchartdldr_pi.so
shrinking /nix/store/z7rhwhgy2c4454db7316560ay9zrvc3f-opencpn-4.8.8/lib/opencpn/libwmm_pi.so
shrinking /nix/store/z7rhwhgy2c4454db7316560ay9zrvc3f-opencpn-4.8.8/lib/opencpn/libgrib_pi.so
shrinking /nix/store/z7rhwhgy2c4454db7316560ay9zrvc3f-opencpn-4.8.8/bin/opencpn
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7rhwhgy2c4454db7316560ay9zrvc3f-opencpn-4.8.8/lib  /nix/store/z7rhwhgy2c4454db7316560ay9zrvc3f-opencpn-4.8.8/bin
patching script interpreter paths in /nix/store/z7rhwhgy2c4454db7316560ay9zrvc3f-opencpn-4.8.8
checking for references to /build in /nix/store/z7rhwhgy2c4454db7316560ay9zrvc3f-opencpn-4.8.8...
```
