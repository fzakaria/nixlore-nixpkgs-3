From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez-alsa: init at 1.3.1
Date: Sun, 23 Sep 2018 21:13:48 +0000
Message-ID: <47236.c423848394@nixpkgs.nixlore.dev>
In-Reply-To: <47236@nixpkgs.nixlore.dev>
References: <47236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47236#issuecomment-423848394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47236&attempt_id=da31e491-1711-45a9-b0dc-ba8f24ca2c7c)

Attempted: bluez-alsa

Partial log (click to expand)
```
shrinking /nix/store/m92x49mcy2b112lxgw5mx0s1qp3753mg-bluez-alsa-1.3.1/bin/bluealsa-rfcomm
shrinking /nix/store/m92x49mcy2b112lxgw5mx0s1qp3753mg-bluez-alsa-1.3.1/bin/bluealsa-aplay
shrinking /nix/store/m92x49mcy2b112lxgw5mx0s1qp3753mg-bluez-alsa-1.3.1/bin/bluealsa
shrinking /nix/store/m92x49mcy2b112lxgw5mx0s1qp3753mg-bluez-alsa-1.3.1/lib/alsa-lib/libasound_module_pcm_bluealsa.so
shrinking /nix/store/m92x49mcy2b112lxgw5mx0s1qp3753mg-bluez-alsa-1.3.1/lib/alsa-lib/libasound_module_ctl_bluealsa.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m92x49mcy2b112lxgw5mx0s1qp3753mg-bluez-alsa-1.3.1/lib  /nix/store/m92x49mcy2b112lxgw5mx0s1qp3753mg-bluez-alsa-1.3.1/bin
patching script interpreter paths in /nix/store/m92x49mcy2b112lxgw5mx0s1qp3753mg-bluez-alsa-1.3.1
checking for references to /build in /nix/store/m92x49mcy2b112lxgw5mx0s1qp3753mg-bluez-alsa-1.3.1...
/nix/store/m92x49mcy2b112lxgw5mx0s1qp3753mg-bluez-alsa-1.3.1
```
