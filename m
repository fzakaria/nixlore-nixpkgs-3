From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.1.2 -> 1.1.4
Date: Wed, 03 Oct 2018 21:02:28 +0000
Message-ID: <47807.c426801839@nixpkgs.nixlore.dev>
In-Reply-To: <47807@nixpkgs.nixlore.dev>
References: <47807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47807#issuecomment-426801839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47807&attempt_id=8a78fe5c-872d-4ed4-9339-bc9cfc812118)

Attempted: containerd

Partial log (click to expand)
```
shrinking /nix/store/mjr97bc3kjpqa4qi2qc65bz3yr6xp522-containerd-1.1.4/bin/containerd-shim
cannot find section .dynamic
shrinking /nix/store/mjr97bc3kjpqa4qi2qc65bz3yr6xp522-containerd-1.1.4/bin/containerd-stress
shrinking /nix/store/mjr97bc3kjpqa4qi2qc65bz3yr6xp522-containerd-1.1.4/bin/ctr
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mjr97bc3kjpqa4qi2qc65bz3yr6xp522-containerd-1.1.4/bin
patching script interpreter paths in /nix/store/mjr97bc3kjpqa4qi2qc65bz3yr6xp522-containerd-1.1.4
checking for references to /build in /nix/store/mjr97bc3kjpqa4qi2qc65bz3yr6xp522-containerd-1.1.4...
cannot find section .dynamic
/nix/store/mjr97bc3kjpqa4qi2qc65bz3yr6xp522-containerd-1.1.4
```
