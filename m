From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.0.2 -> 1.0.3
Date: Sun, 08 Apr 2018 00:42:17 +0000
Message-ID: <38580.c379509653@nixpkgs.nixlore.dev>
In-Reply-To: <38580@nixpkgs.nixlore.dev>
References: <38580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38580#issuecomment-379509653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38580&attempt_id=fcfe211e-4fc7-47f2-a6ff-2f979e10acf4)

Attempted: containerd

Partial log (click to expand)
```
shrinking /nix/store/qmgzfad2cazgv7j1k31pqs512b59b8hp-containerd-1.0.3/bin/containerd-shim
cannot find section .dynamic
shrinking /nix/store/qmgzfad2cazgv7j1k31pqs512b59b8hp-containerd-1.0.3/bin/containerd-stress
shrinking /nix/store/qmgzfad2cazgv7j1k31pqs512b59b8hp-containerd-1.0.3/bin/ctr
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qmgzfad2cazgv7j1k31pqs512b59b8hp-containerd-1.0.3/bin
patching script interpreter paths in /nix/store/qmgzfad2cazgv7j1k31pqs512b59b8hp-containerd-1.0.3
checking for references to /build in /nix/store/qmgzfad2cazgv7j1k31pqs512b59b8hp-containerd-1.0.3...
cannot find section .dynamic
/nix/store/qmgzfad2cazgv7j1k31pqs512b59b8hp-containerd-1.0.3
```
