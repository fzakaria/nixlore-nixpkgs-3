From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: 16.01 -> 17.12, fix build
Date: Sat, 10 Mar 2018 19:26:37 +0000
Message-ID: <36666.c372058115@nixpkgs.nixlore.dev>
In-Reply-To: <36666@nixpkgs.nixlore.dev>
References: <36666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36666#issuecomment-372058115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36666&attempt_id=a3b410ec-8871-4fa3-b70f-066db5fbd119)

Attempted: codeblocks

Partial log (click to expand)
```
shrinking /nix/store/g697v2dx724047b5yf8r0w7c0p29xyc7-codeblocks-17.12/lib/codeblocks/plugins/libdefaultmimehandler.so
shrinking /nix/store/g697v2dx724047b5yf8r0w7c0p29xyc7-codeblocks-17.12/bin/cb_console_runner
shrinking /nix/store/g697v2dx724047b5yf8r0w7c0p29xyc7-codeblocks-17.12/bin/cb_share_config
shrinking /nix/store/g697v2dx724047b5yf8r0w7c0p29xyc7-codeblocks-17.12/bin/codeblocks
gzipping man pages under /nix/store/g697v2dx724047b5yf8r0w7c0p29xyc7-codeblocks-17.12/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g697v2dx724047b5yf8r0w7c0p29xyc7-codeblocks-17.12/lib  /nix/store/g697v2dx724047b5yf8r0w7c0p29xyc7-codeblocks-17.12/bin 
patching script interpreter paths in /nix/store/g697v2dx724047b5yf8r0w7c0p29xyc7-codeblocks-17.12
checking for references to /tmp/nix-build-codeblocks-17.12.drv-0 in /nix/store/g697v2dx724047b5yf8r0w7c0p29xyc7-codeblocks-17.12...
/nix/store/g697v2dx724047b5yf8r0w7c0p29xyc7-codeblocks-17.12
```
