From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-hardware-monitor-plugin: 1.5.0 -> 1.6.0
Date: Wed, 21 Mar 2018 14:53:22 +0000
Message-ID: <37572.c374965531@nixpkgs.nixlore.dev>
In-Reply-To: <37572@nixpkgs.nixlore.dev>
References: <37572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37572#issuecomment-374965531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37572&attempt_id=b376cbf5-610f-46fb-852f-c379edd02770)

Attempted: xfce.xfce4-hardware-monitor-plugin

Partial log (click to expand)
```
make[1]: Leaving directory '/build/xfce4-hardware-monitor-plugin-1.6.0'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wrwp2vnvxpkgf6daq72yx22p3sblrjar-xfce4-hardware-monitor-plugin-1.6.0
shrinking /nix/store/wrwp2vnvxpkgf6daq72yx22p3sblrjar-xfce4-hardware-monitor-plugin-1.6.0/lib/xfce4/panel/plugins/libhardwaremonitor.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wrwp2vnvxpkgf6daq72yx22p3sblrjar-xfce4-hardware-monitor-plugin-1.6.0/lib
patching script interpreter paths in /nix/store/wrwp2vnvxpkgf6daq72yx22p3sblrjar-xfce4-hardware-monitor-plugin-1.6.0
checking for references to /build in /nix/store/wrwp2vnvxpkgf6daq72yx22p3sblrjar-xfce4-hardware-monitor-plugin-1.6.0...
/nix/store/wrwp2vnvxpkgf6daq72yx22p3sblrjar-xfce4-hardware-monitor-plugin-1.6.0
```
