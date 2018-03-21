From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-hardware-monitor-plugin: 1.5.0 -> 1.6.0
Date: Wed, 21 Mar 2018 14:51:56 +0000
Message-ID: <37572.c374964973@nixpkgs.nixlore.dev>
In-Reply-To: <37572@nixpkgs.nixlore.dev>
References: <37572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37572#issuecomment-374964973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37572&attempt_id=825485d8-7e69-4587-9449-e28481ca3854)

Attempted: xfce.xfce4-hardware-monitor-plugin

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-xfce4-hardware-monitor-plugin-1.6.0.drv-0/xfce4-hardware-monitor-plugin-1.6.0'
make[1]: Leaving directory '/tmp/nix-build-xfce4-hardware-monitor-plugin-1.6.0.drv-0/xfce4-hardware-monitor-plugin-1.6.0'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7c7lfqhq2ml0a8snjsvdrhahg8idpvs1-xfce4-hardware-monitor-plugin-1.6.0
shrinking /nix/store/7c7lfqhq2ml0a8snjsvdrhahg8idpvs1-xfce4-hardware-monitor-plugin-1.6.0/lib/xfce4/panel/plugins/libhardwaremonitor.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7c7lfqhq2ml0a8snjsvdrhahg8idpvs1-xfce4-hardware-monitor-plugin-1.6.0/lib
patching script interpreter paths in /nix/store/7c7lfqhq2ml0a8snjsvdrhahg8idpvs1-xfce4-hardware-monitor-plugin-1.6.0
checking for references to /tmp/nix-build-xfce4-hardware-monitor-plugin-1.6.0.drv-0 in /nix/store/7c7lfqhq2ml0a8snjsvdrhahg8idpvs1-xfce4-hardware-monitor-plugin-1.6.0...
```
