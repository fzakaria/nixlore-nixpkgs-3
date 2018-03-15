From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 1.9.2 -> 2.0.0
Date: Thu, 15 Mar 2018 18:46:50 +0000
Message-ID: <37136.c373483602@nixpkgs.nixlore.dev>
In-Reply-To: <37136@nixpkgs.nixlore.dev>
References: <37136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37136#issuecomment-373483602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37136&attempt_id=22088110-e76d-4760-af52-574ed1493331)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/4wwg83liy1bdignjg1vdfkxbckpd43jb-urh-2.0.0/lib/python3.6/site-packages/urh/cythonext/path_creator.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/4wwg83liy1bdignjg1vdfkxbckpd43jb-urh-2.0.0/lib/python3.6/site-packages/urh/cythonext/util.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/4wwg83liy1bdignjg1vdfkxbckpd43jb-urh-2.0.0/lib/python3.6/site-packages/urh/cythonext/signalFunctions.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/4wwg83liy1bdignjg1vdfkxbckpd43jb-urh-2.0.0/lib/python3.6/site-packages/urh/dev/native/lib/hackrf.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/4wwg83liy1bdignjg1vdfkxbckpd43jb-urh-2.0.0/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr_fallback.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4wwg83liy1bdignjg1vdfkxbckpd43jb-urh-2.0.0/lib  /nix/store/4wwg83liy1bdignjg1vdfkxbckpd43jb-urh-2.0.0/bin 
patching script interpreter paths in /nix/store/4wwg83liy1bdignjg1vdfkxbckpd43jb-urh-2.0.0
checking for references to /tmp/nix-build-urh-2.0.0.drv-0 in /nix/store/4wwg83liy1bdignjg1vdfkxbckpd43jb-urh-2.0.0...
wrapping `/nix/store/4wwg83liy1bdignjg1vdfkxbckpd43jb-urh-2.0.0/bin/urh'...
```
