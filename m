From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add separate output "ga" for qemu-ga guest agent
Date: Fri, 20 Apr 2018 12:06:04 +0000
Message-ID: <39212.c383075292@nixpkgs.nixlore.dev>
In-Reply-To: <39212@nixpkgs.nixlore.dev>
References: <39212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39212#issuecomment-383075292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39212&attempt_id=92835563-63b8-4b6a-b5ee-b0dec7edfcd6)

Attempted: qemu_kvm

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/06136lbirkzwmc6x4fa0ba046r3cb91w-qemu-host-cpu-only-2.11.1/libexec  /nix/store/06136lbirkzwmc6x4fa0ba046r3cb91w-qemu-host-cpu-only-2.11.1/bin
patching script interpreter paths in /nix/store/06136lbirkzwmc6x4fa0ba046r3cb91w-qemu-host-cpu-only-2.11.1
checking for references to /build in /nix/store/06136lbirkzwmc6x4fa0ba046r3cb91w-qemu-host-cpu-only-2.11.1...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
/nix/store/06136lbirkzwmc6x4fa0ba046r3cb91w-qemu-host-cpu-only-2.11.1
```
