From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 1.7.1 -> 1.9.2
Date: Wed, 28 Feb 2018 05:04:29 +0000
Message-ID: <36079.c369122744@nixpkgs.nixlore.dev>
In-Reply-To: <36079@nixpkgs.nixlore.dev>
References: <36079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36079#issuecomment-369122744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36079&attempt_id=ea9f9cf7-99e7-4846-8ee1-58861e1eb1ed)

Partial log (click to expand)
```
shrinking /nix/store/lmai5nljfdfka498cvh0b265qi22x8r8-urh-1.9.2/lib/python3.6/site-packages/urh/cythonext/path_creator.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/lmai5nljfdfka498cvh0b265qi22x8r8-urh-1.9.2/lib/python3.6/site-packages/urh/cythonext/util.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/lmai5nljfdfka498cvh0b265qi22x8r8-urh-1.9.2/lib/python3.6/site-packages/urh/cythonext/signalFunctions.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/lmai5nljfdfka498cvh0b265qi22x8r8-urh-1.9.2/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr_fallback.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/lmai5nljfdfka498cvh0b265qi22x8r8-urh-1.9.2/lib/python3.6/site-packages/urh/dev/native/lib/hackrf.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lmai5nljfdfka498cvh0b265qi22x8r8-urh-1.9.2/lib  /nix/store/lmai5nljfdfka498cvh0b265qi22x8r8-urh-1.9.2/bin 
patching script interpreter paths in /nix/store/lmai5nljfdfka498cvh0b265qi22x8r8-urh-1.9.2
checking for references to /tmp/nix-build-urh-1.9.2.drv-0 in /nix/store/lmai5nljfdfka498cvh0b265qi22x8r8-urh-1.9.2...
wrapping `/nix/store/lmai5nljfdfka498cvh0b265qi22x8r8-urh-1.9.2/bin/urh'...
```
