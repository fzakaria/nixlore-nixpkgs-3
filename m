From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.0.0 -> 2.0.1
Date: Fri, 30 Mar 2018 17:14:58 +0000
Message-ID: <38130.c377573728@nixpkgs.nixlore.dev>
In-Reply-To: <38130@nixpkgs.nixlore.dev>
References: <38130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38130#issuecomment-377573728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38130&attempt_id=ce01c826-2ad8-46bb-8a5c-b9b583535221)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/29377wngwlydpc5x0cdc7fks4pr6fs6k-urh-2.0.1/lib/python3.6/site-packages/urh/cythonext/util.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/29377wngwlydpc5x0cdc7fks4pr6fs6k-urh-2.0.1/lib/python3.6/site-packages/urh/cythonext/signalFunctions.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/29377wngwlydpc5x0cdc7fks4pr6fs6k-urh-2.0.1/lib/python3.6/site-packages/urh/dev/native/lib/hackrf.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/29377wngwlydpc5x0cdc7fks4pr6fs6k-urh-2.0.1/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr_fallback.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/29377wngwlydpc5x0cdc7fks4pr6fs6k-urh-2.0.1/lib  /nix/store/29377wngwlydpc5x0cdc7fks4pr6fs6k-urh-2.0.1/bin
patching script interpreter paths in /nix/store/29377wngwlydpc5x0cdc7fks4pr6fs6k-urh-2.0.1
checking for references to /tmp/nix-build-urh-2.0.1.drv-0 in /nix/store/29377wngwlydpc5x0cdc7fks4pr6fs6k-urh-2.0.1...
wrapping `/nix/store/29377wngwlydpc5x0cdc7fks4pr6fs6k-urh-2.0.1/bin/urh'...
postPatchMkspecs
```
