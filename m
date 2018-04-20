From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add separate output "ga" for qemu-ga guest agent
Date: Fri, 20 Apr 2018 09:35:25 +0000
Message-ID: <39212.c383042387@nixpkgs.nixlore.dev>
In-Reply-To: <39212@nixpkgs.nixlore.dev>
References: <39212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39212#issuecomment-383042387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39212&attempt_id=7ff1445f-b11f-4aca-8d5d-ed0c300df848)

Attempted: qemu

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/n3agc2y76s57kyhbz7limr7w8b3c1bcl-qemu-2.11.1/libexec  /nix/store/n3agc2y76s57kyhbz7limr7w8b3c1bcl-qemu-2.11.1/bin
patching script interpreter paths in /nix/store/n3agc2y76s57kyhbz7limr7w8b3c1bcl-qemu-2.11.1
checking for references to /build in /nix/store/n3agc2y76s57kyhbz7limr7w8b3c1bcl-qemu-2.11.1...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
/nix/store/n3agc2y76s57kyhbz7limr7w8b3c1bcl-qemu-2.11.1
```
