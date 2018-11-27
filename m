From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm_sensors: 3.4.0 -> 3.5.0
Date: Tue, 27 Nov 2018 16:14:32 +0000
Message-ID: <51117.c442118136@nixpkgs.nixlore.dev>
In-Reply-To: <51117@nixpkgs.nixlore.dev>
References: <51117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51117#issuecomment-442118136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51117&attempt_id=4dd0c7eb-638c-4ead-9ef9-3a5eeac678e9)

Attempted: lm_sensors

Partial log (click to expand)
```
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cs5pjdyac2dyvimx2mhf3skh981j0lki-lm-sensors-3.5.0/lib  /nix/store/cs5pjdyac2dyvimx2mhf3skh981j0lki-lm-sensors-3.5.0/bin  /nix/store/cs5pjdyac2dyvimx2mhf3skh981j0lki-lm-sensors-3.5.0/sbin
patching script interpreter paths in /nix/store/cs5pjdyac2dyvimx2mhf3skh981j0lki-lm-sensors-3.5.0
/nix/store/cs5pjdyac2dyvimx2mhf3skh981j0lki-lm-sensors-3.5.0/bin/sensors-conf-convert: interpreter directive changed from "/usr/bin/perl -w -pi.old" to "/nix/store/nv50smxc219sc49cwgvp0fi9w172y1b4-perl-5.28.0/bin/perl -w -pi.old"
/nix/store/cs5pjdyac2dyvimx2mhf3skh981j0lki-lm-sensors-3.5.0/sbin/pwmconfig: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
/nix/store/cs5pjdyac2dyvimx2mhf3skh981j0lki-lm-sensors-3.5.0/sbin/fancontrol: interpreter directive changed from "/bin/bash" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/bash"
/nix/store/cs5pjdyac2dyvimx2mhf3skh981j0lki-lm-sensors-3.5.0/sbin/sensors-detect: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/nv50smxc219sc49cwgvp0fi9w172y1b4-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/cs5pjdyac2dyvimx2mhf3skh981j0lki-lm-sensors-3.5.0...
moving /nix/store/cs5pjdyac2dyvimx2mhf3skh981j0lki-lm-sensors-3.5.0/sbin/* to /nix/store/cs5pjdyac2dyvimx2mhf3skh981j0lki-lm-sensors-3.5.0/bin
/nix/store/cs5pjdyac2dyvimx2mhf3skh981j0lki-lm-sensors-3.5.0
```
