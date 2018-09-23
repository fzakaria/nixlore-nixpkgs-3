From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez-alsa: init at 1.3.1
Date: Sun, 23 Sep 2018 21:08:28 +0000
Message-ID: <47236.c423848058@nixpkgs.nixlore.dev>
In-Reply-To: <47236@nixpkgs.nixlore.dev>
References: <47236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47236#issuecomment-423848058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47236&attempt_id=99458d55-ce91-4d08-ad79-35692655cc9d)

Attempted: bluez-alsa

Partial log (click to expand)
```
shrinking /nix/store/kf6d2iilyrj25j3hkf07p4l42r2kdmil-bluez-alsa-1.3.1/lib/alsa-lib/libasound_module_ctl_bluealsa.so
shrinking /nix/store/kf6d2iilyrj25j3hkf07p4l42r2kdmil-bluez-alsa-1.3.1/bin/hcitop
shrinking /nix/store/kf6d2iilyrj25j3hkf07p4l42r2kdmil-bluez-alsa-1.3.1/bin/bluealsa-rfcomm
shrinking /nix/store/kf6d2iilyrj25j3hkf07p4l42r2kdmil-bluez-alsa-1.3.1/bin/bluealsa-aplay
shrinking /nix/store/kf6d2iilyrj25j3hkf07p4l42r2kdmil-bluez-alsa-1.3.1/bin/bluealsa
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kf6d2iilyrj25j3hkf07p4l42r2kdmil-bluez-alsa-1.3.1/lib  /nix/store/kf6d2iilyrj25j3hkf07p4l42r2kdmil-bluez-alsa-1.3.1/bin
patching script interpreter paths in /nix/store/kf6d2iilyrj25j3hkf07p4l42r2kdmil-bluez-alsa-1.3.1
checking for references to /build in /nix/store/kf6d2iilyrj25j3hkf07p4l42r2kdmil-bluez-alsa-1.3.1...
/nix/store/kf6d2iilyrj25j3hkf07p4l42r2kdmil-bluez-alsa-1.3.1
```
