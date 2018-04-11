From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaPlugins: 1.1.5 -> 1.1.6
Date: Wed, 11 Apr 2018 09:41:29 +0000
Message-ID: <38745.c380392028@nixpkgs.nixlore.dev>
In-Reply-To: <38745@nixpkgs.nixlore.dev>
References: <38745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38745#issuecomment-380392028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38745&attempt_id=227656e3-9923-4117-ba08-417c0cd07d3c)

Attempted: alsaPlugins

Partial log (click to expand)
```
shrinking /nix/store/cq3ziqs3gryfdb1wdl8x5jx4p2cjlmyk-alsa-plugins-1.1.6/lib/alsa-lib/libasound_module_pcm_usb_stream.so
shrinking /nix/store/cq3ziqs3gryfdb1wdl8x5jx4p2cjlmyk-alsa-plugins-1.1.6/lib/alsa-lib/libasound_module_pcm_vdownmix.so
shrinking /nix/store/cq3ziqs3gryfdb1wdl8x5jx4p2cjlmyk-alsa-plugins-1.1.6/lib/alsa-lib/libasound_module_pcm_upmix.so
shrinking /nix/store/cq3ziqs3gryfdb1wdl8x5jx4p2cjlmyk-alsa-plugins-1.1.6/lib/alsa-lib/libasound_module_pcm_oss.so
shrinking /nix/store/cq3ziqs3gryfdb1wdl8x5jx4p2cjlmyk-alsa-plugins-1.1.6/lib/alsa-lib/libasound_module_ctl_oss.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cq3ziqs3gryfdb1wdl8x5jx4p2cjlmyk-alsa-plugins-1.1.6/lib
patching script interpreter paths in /nix/store/cq3ziqs3gryfdb1wdl8x5jx4p2cjlmyk-alsa-plugins-1.1.6
checking for references to /build in /nix/store/cq3ziqs3gryfdb1wdl8x5jx4p2cjlmyk-alsa-plugins-1.1.6...
/nix/store/cq3ziqs3gryfdb1wdl8x5jx4p2cjlmyk-alsa-plugins-1.1.6
```
