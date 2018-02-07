From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [17.09] mpv: fix CVE-2018-6460
Date: Wed, 07 Feb 2018 10:54:58 +0000
Message-ID: <34693.c363732651@nixpkgs.nixlore.dev>
In-Reply-To: <34693@nixpkgs.nixlore.dev>
References: <34693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34693#issuecomment-363732651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34693&attempt_id=59f24183-3234-44d3-81c2-e7f0168cfa80)

Partial log (click to expand)
```
shrinking /nix/store/mdby3d0dxv47qcn97y3zppy8bjb4628y-rubberband-1.8.1/lib/ladspa/ladspa-rubberband.so
shrinking /nix/store/mdby3d0dxv47qcn97y3zppy8bjb4628y-rubberband-1.8.1/lib/vamp/vamp-rubberband.so
shrinking /nix/store/mdby3d0dxv47qcn97y3zppy8bjb4628y-rubberband-1.8.1/bin/rubberband
stripping (with flags -S) in /nix/store/mdby3d0dxv47qcn97y3zppy8bjb4628y-rubberband-1.8.1/lib  /nix/store/mdby3d0dxv47qcn97y3zppy8bjb4628y-rubberband-1.8.1/bin
patching script interpreter paths in /nix/store/mdby3d0dxv47qcn97y3zppy8bjb4628y-rubberband-1.8.1
checking for references to /build in /nix/store/mdby3d0dxv47qcn97y3zppy8bjb4628y-rubberband-1.8.1...
cannot build derivation '/nix/store/3kd5mbvl7wqm60nnak8fq2nb92jm0grj-ffmpeg-3.3.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jxwp7px983pv8ghjip3l9r2midzagymh-youtube-dl-2017.10.20.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l0wm4afyiwwzzhqskszyz268ddjk6fdd-mpv-0.27.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/l0wm4afyiwwzzhqskszyz268ddjk6fdd-mpv-0.27.0.drv' failed
```
