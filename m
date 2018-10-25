From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.1.4 -> 1.2.0
Date: Thu, 25 Oct 2018 16:18:34 +0000
Message-ID: <49101.c433114945@nixpkgs.nixlore.dev>
In-Reply-To: <49101@nixpkgs.nixlore.dev>
References: <49101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49101#issuecomment-433114945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49101&attempt_id=76fbeee7-011e-4696-bb86-ee30327e4064)

Attempted: containerd

Partial log (click to expand)
```
cannot find section .dynamic
shrinking /nix/store/kh8692sp9rm85ski60c68sadkhr00vnw-containerd-1.2.0/bin/containerd-stress
shrinking /nix/store/kh8692sp9rm85ski60c68sadkhr00vnw-containerd-1.2.0/bin/ctr
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kh8692sp9rm85ski60c68sadkhr00vnw-containerd-1.2.0/bin
patching script interpreter paths in /nix/store/kh8692sp9rm85ski60c68sadkhr00vnw-containerd-1.2.0
checking for references to /build in /nix/store/kh8692sp9rm85ski60c68sadkhr00vnw-containerd-1.2.0...
cannot find section .dynamic
cannot find section .dynamic
/nix/store/kh8692sp9rm85ski60c68sadkhr00vnw-containerd-1.2.0
```
