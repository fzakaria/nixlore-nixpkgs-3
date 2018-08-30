From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.2.3 -> 2.2.4
Date: Thu, 30 Aug 2018 16:19:03 +0000
Message-ID: <45793.c417378573@nixpkgs.nixlore.dev>
In-Reply-To: <45793@nixpkgs.nixlore.dev>
References: <45793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45793#issuecomment-417378573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45793&attempt_id=0f983c31-aaad-46b6-9932-34cf920a97b3)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/h6i3y5a70pfyw3za9x72ywh98n848nb1-urh-2.2.4/lib/python3.6/site-packages/urh/dev/native/lib/hackrf.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/h6i3y5a70pfyw3za9x72ywh98n848nb1-urh-2.2.4/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h6i3y5a70pfyw3za9x72ywh98n848nb1-urh-2.2.4/lib  /nix/store/h6i3y5a70pfyw3za9x72ywh98n848nb1-urh-2.2.4/bin
patching script interpreter paths in /nix/store/h6i3y5a70pfyw3za9x72ywh98n848nb1-urh-2.2.4
checking for references to /build in /nix/store/h6i3y5a70pfyw3za9x72ywh98n848nb1-urh-2.2.4...
wrapping `/nix/store/h6i3y5a70pfyw3za9x72ywh98n848nb1-urh-2.2.4/bin/urh_cli'...
wrapping `/nix/store/h6i3y5a70pfyw3za9x72ywh98n848nb1-urh-2.2.4/bin/urh'...
postPatchMkspecs
/nix/store/h6i3y5a70pfyw3za9x72ywh98n848nb1-urh-2.2.4
```
