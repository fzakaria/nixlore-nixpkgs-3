From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.1.2 -> 1.1.4
Date: Wed, 03 Oct 2018 21:02:42 +0000
Message-ID: <47807.c426801916@nixpkgs.nixlore.dev>
In-Reply-To: <47807@nixpkgs.nixlore.dev>
References: <47807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47807#issuecomment-426801916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47807&attempt_id=51387f51-6100-4ddf-9181-8e16509ea5bc)

Attempted: containerd

Partial log (click to expand)
```
shrinking /nix/store/9q5phm4gr12c03cqnacqsc8kg8crgr5n-containerd-1.1.4/bin/containerd-stress
shrinking /nix/store/9q5phm4gr12c03cqnacqsc8kg8crgr5n-containerd-1.1.4/bin/containerd
shrinking /nix/store/9q5phm4gr12c03cqnacqsc8kg8crgr5n-containerd-1.1.4/bin/containerd-release
shrinking /nix/store/9q5phm4gr12c03cqnacqsc8kg8crgr5n-containerd-1.1.4/bin/ctr
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9q5phm4gr12c03cqnacqsc8kg8crgr5n-containerd-1.1.4/bin
patching script interpreter paths in /nix/store/9q5phm4gr12c03cqnacqsc8kg8crgr5n-containerd-1.1.4
checking for references to /build in /nix/store/9q5phm4gr12c03cqnacqsc8kg8crgr5n-containerd-1.1.4...
cannot find section .dynamic
/nix/store/9q5phm4gr12c03cqnacqsc8kg8crgr5n-containerd-1.1.4
```
