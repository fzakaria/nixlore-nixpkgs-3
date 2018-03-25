From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptlib: fix build
Date: Sun, 25 Mar 2018 16:18:26 +0000
Message-ID: <37772.c375982552@nixpkgs.nixlore.dev>
In-Reply-To: <37772@nixpkgs.nixlore.dev>
References: <37772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37772#issuecomment-375982552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37772&attempt_id=885c617b-a4d8-444c-beb7-e2c5cdadc339)

Attempted: ptlib

Partial log (click to expand)
```
shrinking /nix/store/bn5w7ppsawxy57j7r33rrcgcx7rjmj9k-ptlib-2.10.11/lib/ptlib-2.10.11/devices/videoinput/v4l2_pwplugin.so
shrinking /nix/store/bn5w7ppsawxy57j7r33rrcgcx7rjmj9k-ptlib-2.10.11/lib/ptlib-2.10.11/devices/sound/alsa_pwplugin.so
shrinking /nix/store/bn5w7ppsawxy57j7r33rrcgcx7rjmj9k-ptlib-2.10.11/lib/ptlib-2.10.11/devices/sound/pulse_pwplugin.so
shrinking /nix/store/bn5w7ppsawxy57j7r33rrcgcx7rjmj9k-ptlib-2.10.11/lib/libpt.so.2.10.11
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bn5w7ppsawxy57j7r33rrcgcx7rjmj9k-ptlib-2.10.11/lib  /nix/store/bn5w7ppsawxy57j7r33rrcgcx7rjmj9k-ptlib-2.10.11/bin
patching script interpreter paths in /nix/store/bn5w7ppsawxy57j7r33rrcgcx7rjmj9k-ptlib-2.10.11
/nix/store/bn5w7ppsawxy57j7r33rrcgcx7rjmj9k-ptlib-2.10.11/share/ptlib/make/ptlib-config: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/bn5w7ppsawxy57j7r33rrcgcx7rjmj9k-ptlib-2.10.11...
/nix/store/bn5w7ppsawxy57j7r33rrcgcx7rjmj9k-ptlib-2.10.11
```
