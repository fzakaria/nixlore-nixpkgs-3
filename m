From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: Add extraModules config option
Date: Wed, 17 Oct 2018 19:29:47 +0000
Message-ID: <48639.c430758254@nixpkgs.nixlore.dev>
In-Reply-To: <48639@nixpkgs.nixlore.dev>
References: <48639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48639#issuecomment-430758254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48639&attempt_id=60b57198-a7b2-4ea5-8c04-86b51c0c2bdb)

Attempted: pulseaudio-modules-bt

Partial log (click to expand)
```
shrinking /nix/store/mds0745zkcsppnnbbxgzhdwmimlavbvh-pulseaudio-modules-bt-unstable-2018-10-16/lib/pulse-12.2/modules/module-bluetooth-policy.so
shrinking /nix/store/mds0745zkcsppnnbbxgzhdwmimlavbvh-pulseaudio-modules-bt-unstable-2018-10-16/lib/pulse-12.2/modules/libldacBT_abr.so
shrinking /nix/store/mds0745zkcsppnnbbxgzhdwmimlavbvh-pulseaudio-modules-bt-unstable-2018-10-16/lib/pulse-12.2/modules/module-bluetooth-discover.so
shrinking /nix/store/mds0745zkcsppnnbbxgzhdwmimlavbvh-pulseaudio-modules-bt-unstable-2018-10-16/lib/pulse-12.2/modules/module-bluez5-device.so
shrinking /nix/store/mds0745zkcsppnnbbxgzhdwmimlavbvh-pulseaudio-modules-bt-unstable-2018-10-16/lib/pulse-12.2/modules/libbluez5-util.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mds0745zkcsppnnbbxgzhdwmimlavbvh-pulseaudio-modules-bt-unstable-2018-10-16/lib
patching script interpreter paths in /nix/store/mds0745zkcsppnnbbxgzhdwmimlavbvh-pulseaudio-modules-bt-unstable-2018-10-16
checking for references to /build in /nix/store/mds0745zkcsppnnbbxgzhdwmimlavbvh-pulseaudio-modules-bt-unstable-2018-10-16...
/nix/store/mds0745zkcsppnnbbxgzhdwmimlavbvh-pulseaudio-modules-bt-unstable-2018-10-16
```
