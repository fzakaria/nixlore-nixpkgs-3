From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add separate output "ga" for qemu-ga guest agent
Date: Fri, 20 Apr 2018 11:44:28 +0000
Message-ID: <39212.c383070874@nixpkgs.nixlore.dev>
In-Reply-To: <39212@nixpkgs.nixlore.dev>
References: <39212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39212#issuecomment-383070874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39212&attempt_id=d1faf4e2-e638-4869-9829-b67cb1fa6147)

Attempted: qemu_kvm

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/msh6cnw1iv72g9nqypxvbnsnzn4spdvw-qemu-host-cpu-only-2.11.1/libexec  /nix/store/msh6cnw1iv72g9nqypxvbnsnzn4spdvw-qemu-host-cpu-only-2.11.1/bin
patching script interpreter paths in /nix/store/msh6cnw1iv72g9nqypxvbnsnzn4spdvw-qemu-host-cpu-only-2.11.1
checking for references to /build in /nix/store/msh6cnw1iv72g9nqypxvbnsnzn4spdvw-qemu-host-cpu-only-2.11.1...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
/nix/store/msh6cnw1iv72g9nqypxvbnsnzn4spdvw-qemu-host-cpu-only-2.11.1
```
