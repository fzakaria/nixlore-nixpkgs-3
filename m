From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaPlugins: 1.1.5 -> 1.1.6
Date: Wed, 11 Apr 2018 09:49:03 +0000
Message-ID: <38745.c380394148@nixpkgs.nixlore.dev>
In-Reply-To: <38745@nixpkgs.nixlore.dev>
References: <38745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38745#issuecomment-380394148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38745&attempt_id=ec5f10db-9e60-453a-a252-231550cffd1b)

Attempted: alsaPlugins

Partial log (click to expand)
```
shrinking /nix/store/cak73591y0nnrnqw3ls6cpg59d73y5s1-alsa-plugins-1.1.6/lib/alsa-lib/libasound_module_ctl_pulse.so
shrinking /nix/store/cak73591y0nnrnqw3ls6cpg59d73y5s1-alsa-plugins-1.1.6/lib/alsa-lib/libasound_module_rate_speexrate.so
shrinking /nix/store/cak73591y0nnrnqw3ls6cpg59d73y5s1-alsa-plugins-1.1.6/lib/alsa-lib/libasound_module_pcm_usb_stream.so
shrinking /nix/store/cak73591y0nnrnqw3ls6cpg59d73y5s1-alsa-plugins-1.1.6/lib/alsa-lib/libasound_module_pcm_upmix.so
shrinking /nix/store/cak73591y0nnrnqw3ls6cpg59d73y5s1-alsa-plugins-1.1.6/lib/alsa-lib/libasound_module_pcm_jack.so
shrinking /nix/store/cak73591y0nnrnqw3ls6cpg59d73y5s1-alsa-plugins-1.1.6/lib/alsa-lib/libasound_module_pcm_vdownmix.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cak73591y0nnrnqw3ls6cpg59d73y5s1-alsa-plugins-1.1.6/lib
patching script interpreter paths in /nix/store/cak73591y0nnrnqw3ls6cpg59d73y5s1-alsa-plugins-1.1.6
checking for references to /tmp/nix-build-alsa-plugins-1.1.6.drv-0 in /nix/store/cak73591y0nnrnqw3ls6cpg59d73y5s1-alsa-plugins-1.1.6...
```
