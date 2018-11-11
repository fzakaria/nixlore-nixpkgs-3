From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable CGROUP_HUGETLB, CGROUP_PERF, CGROUP_RDMA
Date: Sun, 11 Nov 2018 08:29:51 +0000
Message-ID: <50225.c437652217@nixpkgs.nixlore.dev>
In-Reply-To: <50225@nixpkgs.nixlore.dev>
References: <50225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50225#issuecomment-437652217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50225&attempt_id=0b5ed15d-9a67-4e90-a187-2490a3d211ff)

Attempted: linux

Partial log (click to expand)
```
gzipping man pages under /nix/store/s1b3ydqc08br7rn13vn2ilj1isrcvlqr-bc-1.07.1/share/man/
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s1b3ydqc08br7rn13vn2ilj1isrcvlqr-bc-1.07.1/bin
/nix/store/hgyjgr5bzjlxgni3brpzkdpsdq7rzrz1-patch-shebangs.sh: line 105: [: missing `]'
patching script interpreter paths in /nix/store/s1b3ydqc08br7rn13vn2ilj1isrcvlqr-bc-1.07.1
checking for references to /build in /nix/store/s1b3ydqc08br7rn13vn2ilj1isrcvlqr-bc-1.07.1...
output '/nix/store/s1b3ydqc08br7rn13vn2ilj1isrcvlqr-bc-1.07.1' is not allowed to refer to the following paths:
  /nix/store/4gbglwv7an4vjicfv2mc9a43v3h52pgd-flex-2.6.4
cannot build derivation '/nix/store/jl0bh04z5qwkwpnynlz94nxv4byk936c-linux-4.14.79.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jl0bh04z5qwkwpnynlz94nxv4byk936c-linux-4.14.79.drv' failed
```
