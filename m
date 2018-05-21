From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heaptrack: 2018-01-28 -> 1.1.0
Date: Mon, 21 May 2018 21:30:31 +0000
Message-ID: <40894.c390788980@nixpkgs.nixlore.dev>
In-Reply-To: <40894@nixpkgs.nixlore.dev>
References: <40894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40894#issuecomment-390788980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40894&attempt_id=461058aa-dcf9-471e-8bfe-199d9ab7add0)

Attempted: heaptrack

Partial log (click to expand)
```
shrinking /nix/store/l4pnrl1j7qyl1k29jjxp76ddkch5363w-heaptrack-1.1.0/lib/heaptrack/libheaptrack_preload.so
shrinking /nix/store/l4pnrl1j7qyl1k29jjxp76ddkch5363w-heaptrack-1.1.0/bin/heaptrack_gui
shrinking /nix/store/l4pnrl1j7qyl1k29jjxp76ddkch5363w-heaptrack-1.1.0/bin/heaptrack_print
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l4pnrl1j7qyl1k29jjxp76ddkch5363w-heaptrack-1.1.0/lib  /nix/store/l4pnrl1j7qyl1k29jjxp76ddkch5363w-heaptrack-1.1.0/bin
patching script interpreter paths in /nix/store/l4pnrl1j7qyl1k29jjxp76ddkch5363w-heaptrack-1.1.0
/nix/store/l4pnrl1j7qyl1k29jjxp76ddkch5363w-heaptrack-1.1.0/bin/heaptrack: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/l4pnrl1j7qyl1k29jjxp76ddkch5363w-heaptrack-1.1.0...
postPatchMkspecs
/nix/store/l4pnrl1j7qyl1k29jjxp76ddkch5363w-heaptrack-1.1.0
```
