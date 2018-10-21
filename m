From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl/tk: 8.6.6 -> 8.6.8 and create library symlink
Date: Sun, 21 Oct 2018 21:05:41 +0000
Message-ID: <35069.c431703904@nixpkgs.nixlore.dev>
In-Reply-To: <35069@nixpkgs.nixlore.dev>
References: <35069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35069#issuecomment-431703904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35069&attempt_id=4f550ee5-dcbe-4430-8d14-11fa167e9ef2)

Attempted: tcl, tk, scid-vs-pc

Partial log (click to expand)
```
shrinking /nix/store/9nhw43qxvzkwb8nvbq9520jn4jz0biyl-scid-vs-pc-4.18.1/bin/fruit
shrinking /nix/store/9nhw43qxvzkwb8nvbq9520jn4jz0biyl-scid-vs-pc-4.18.1/bin/phalanx
shrinking /nix/store/9nhw43qxvzkwb8nvbq9520jn4jz0biyl-scid-vs-pc-4.18.1/bin/scidt
shrinking /nix/store/9nhw43qxvzkwb8nvbq9520jn4jz0biyl-scid-vs-pc-4.18.1/bin/tcscid
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9nhw43qxvzkwb8nvbq9520jn4jz0biyl-scid-vs-pc-4.18.1/bin
checking for references to /build in /nix/store/9nhw43qxvzkwb8nvbq9520jn4jz0biyl-scid-vs-pc-4.18.1...
/nix/store/mxsabdkjdbdanbh848w3a2sijrvpcsb3-tcl-8.6.8
/nix/store/45c4rdjbrp3c93vck8sk9d4y708nl5k8-tk-8.6.8
/nix/store/9nhw43qxvzkwb8nvbq9520jn4jz0biyl-scid-vs-pc-4.18.1
```
