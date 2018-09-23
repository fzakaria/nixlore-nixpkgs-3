From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez-alsa: init at 1.3.1
Date: Sun, 23 Sep 2018 18:16:54 +0000
Message-ID: <47236.c423836241@nixpkgs.nixlore.dev>
In-Reply-To: <47236@nixpkgs.nixlore.dev>
References: <47236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47236#issuecomment-423836241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47236&attempt_id=dff56e7b-e630-4de7-aec8-41f596d10e7d)

Attempted: bluez-alsa

Partial log (click to expand)
```
shrinking /nix/store/vnacni1c660ipfassxkj3dpzcx4j5kmh-bluez-alsa-1.3.0/bin/bluealsa-rfcomm
shrinking /nix/store/vnacni1c660ipfassxkj3dpzcx4j5kmh-bluez-alsa-1.3.0/bin/bluealsa-aplay
shrinking /nix/store/vnacni1c660ipfassxkj3dpzcx4j5kmh-bluez-alsa-1.3.0/bin/bluealsa
shrinking /nix/store/vnacni1c660ipfassxkj3dpzcx4j5kmh-bluez-alsa-1.3.0/lib/alsa-lib/libasound_module_pcm_bluealsa.so
shrinking /nix/store/vnacni1c660ipfassxkj3dpzcx4j5kmh-bluez-alsa-1.3.0/lib/alsa-lib/libasound_module_ctl_bluealsa.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vnacni1c660ipfassxkj3dpzcx4j5kmh-bluez-alsa-1.3.0/lib  /nix/store/vnacni1c660ipfassxkj3dpzcx4j5kmh-bluez-alsa-1.3.0/bin
patching script interpreter paths in /nix/store/vnacni1c660ipfassxkj3dpzcx4j5kmh-bluez-alsa-1.3.0
checking for references to /build in /nix/store/vnacni1c660ipfassxkj3dpzcx4j5kmh-bluez-alsa-1.3.0...
/nix/store/vnacni1c660ipfassxkj3dpzcx4j5kmh-bluez-alsa-1.3.0
```
