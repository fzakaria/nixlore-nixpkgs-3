From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable CGROUP_HUGETLB, CGROUP_PERF, CGROUP_RDMA
Date: Sun, 11 Nov 2018 08:24:24 +0000
Message-ID: <50225.c437651955@nixpkgs.nixlore.dev>
In-Reply-To: <50225@nixpkgs.nixlore.dev>
References: <50225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50225#issuecomment-437651955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50225&attempt_id=b45a4649-d6aa-48a7-9d15-2da043a08c94)

Attempted: linux

Partial log (click to expand)
```
warning: unused option: X86_INTEL_PSTATE
warning: unused option: X86_MCE
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/179jgv0h2p3lhasyhrhnfpi9c495xkxf-linux-config-4.14.79
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/179jgv0h2p3lhasyhrhnfpi9c495xkxf-linux-config-4.14.79
checking for references to /build in /nix/store/179jgv0h2p3lhasyhrhnfpi9c495xkxf-linux-config-4.14.79...
cannot build derivation '/nix/store/jl0bh04z5qwkwpnynlz94nxv4byk936c-linux-4.14.79.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jl0bh04z5qwkwpnynlz94nxv4byk936c-linux-4.14.79.drv' failed
```
