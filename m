From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.1.1 -> 1.1.2
Date: Fri, 17 Aug 2018 11:29:23 +0000
Message-ID: <45241.c413837082@nixpkgs.nixlore.dev>
In-Reply-To: <45241@nixpkgs.nixlore.dev>
References: <45241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45241#issuecomment-413837082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45241&attempt_id=e07e3cb4-46fa-4138-a638-6db57e67daa2)

Attempted: containerd

Partial log (click to expand)
```
shrinking /nix/store/bwib9qfnp11pymp7km1chbsippy5jyfj-containerd-1.1.2/bin/containerd-shim
cannot find section .dynamic
shrinking /nix/store/bwib9qfnp11pymp7km1chbsippy5jyfj-containerd-1.1.2/bin/containerd-stress
shrinking /nix/store/bwib9qfnp11pymp7km1chbsippy5jyfj-containerd-1.1.2/bin/ctr
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bwib9qfnp11pymp7km1chbsippy5jyfj-containerd-1.1.2/bin
patching script interpreter paths in /nix/store/bwib9qfnp11pymp7km1chbsippy5jyfj-containerd-1.1.2
checking for references to /build in /nix/store/bwib9qfnp11pymp7km1chbsippy5jyfj-containerd-1.1.2...
cannot find section .dynamic
/nix/store/bwib9qfnp11pymp7km1chbsippy5jyfj-containerd-1.1.2
```
