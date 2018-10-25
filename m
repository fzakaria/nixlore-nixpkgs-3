From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.1.4 -> 1.2.0
Date: Thu, 25 Oct 2018 16:21:22 +0000
Message-ID: <49101.c433115898@nixpkgs.nixlore.dev>
In-Reply-To: <49101@nixpkgs.nixlore.dev>
References: <49101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49101#issuecomment-433115898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49101&attempt_id=3d5f9c22-3e39-4439-8068-0c0101b6ae79)

Attempted: containerd

Partial log (click to expand)
```
shrinking /nix/store/v7sc8hb9a3kc0289zy0dzpbyf5jkcf0p-containerd-1.2.0/bin/containerd-shim
cannot find section .dynamic
shrinking /nix/store/v7sc8hb9a3kc0289zy0dzpbyf5jkcf0p-containerd-1.2.0/bin/containerd
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v7sc8hb9a3kc0289zy0dzpbyf5jkcf0p-containerd-1.2.0/bin
patching script interpreter paths in /nix/store/v7sc8hb9a3kc0289zy0dzpbyf5jkcf0p-containerd-1.2.0
checking for references to /build in /nix/store/v7sc8hb9a3kc0289zy0dzpbyf5jkcf0p-containerd-1.2.0...
cannot find section .dynamic
cannot find section .dynamic
/nix/store/v7sc8hb9a3kc0289zy0dzpbyf5jkcf0p-containerd-1.2.0
```
