From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.1.1 -> 2.2.2
Date: Tue, 03 Jul 2018 19:24:37 +0000
Message-ID: <42931.c402266897@nixpkgs.nixlore.dev>
In-Reply-To: <42931@nixpkgs.nixlore.dev>
References: <42931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42931#issuecomment-402266897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42931&attempt_id=553138a8-52b9-4328-bb6d-92ed55e566ec)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/v7164xfx4b3rgbfx064wd3m6dk0fyp8n-urh-2.2.2/lib/python3.6/site-packages/urh/cythonext/util.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/v7164xfx4b3rgbfx064wd3m6dk0fyp8n-urh-2.2.2/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/v7164xfx4b3rgbfx064wd3m6dk0fyp8n-urh-2.2.2/lib/python3.6/site-packages/urh/dev/native/lib/hackrf.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v7164xfx4b3rgbfx064wd3m6dk0fyp8n-urh-2.2.2/lib  /nix/store/v7164xfx4b3rgbfx064wd3m6dk0fyp8n-urh-2.2.2/bin
patching script interpreter paths in /nix/store/v7164xfx4b3rgbfx064wd3m6dk0fyp8n-urh-2.2.2
checking for references to /build in /nix/store/v7164xfx4b3rgbfx064wd3m6dk0fyp8n-urh-2.2.2...
wrapping `/nix/store/v7164xfx4b3rgbfx064wd3m6dk0fyp8n-urh-2.2.2/bin/urh'...
wrapping `/nix/store/v7164xfx4b3rgbfx064wd3m6dk0fyp8n-urh-2.2.2/bin/urh_cli'...
postPatchMkspecs
```
