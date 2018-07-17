From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36: 3.6.5 -> 3.6.6
Date: Tue, 17 Jul 2018 14:31:45 +0000
Message-ID: <43667.c405603137@nixpkgs.nixlore.dev>
In-Reply-To: <43667@nixpkgs.nixlore.dev>
References: <43667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43667#issuecomment-405603137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43667&attempt_id=6a08393c-7d6f-403e-a1bb-e448ced2edbf)

Attempted: python36

Partial log (click to expand)
```
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jkzzk11h5vlx2pq10hx9sh3d36ls9f8p-python3-3.6.6/lib  /nix/store/jkzzk11h5vlx2pq10hx9sh3d36ls9f8p-python3-3.6.6/bin
patching script interpreter paths in /nix/store/jkzzk11h5vlx2pq10hx9sh3d36ls9f8p-python3-3.6.6
/nix/store/jkzzk11h5vlx2pq10hx9sh3d36ls9f8p-python3-3.6.6/lib/python3.6/config-3.6m-aarch64-linux-gnu/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/jkzzk11h5vlx2pq10hx9sh3d36ls9f8p-python3-3.6.6/lib/python3.6/config-3.6m-aarch64-linux-gnu/makesetup: interpreter directive changed from " /bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/jkzzk11h5vlx2pq10hx9sh3d36ls9f8p-python3-3.6.6/lib/python3.6/ctypes/macholib/fetch_macholib: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/jkzzk11h5vlx2pq10hx9sh3d36ls9f8p-python3-3.6.6/bin/python3.6m-config: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/jkzzk11h5vlx2pq10hx9sh3d36ls9f8p-python3-3.6.6...
wrong ELF type
/nix/store/jkzzk11h5vlx2pq10hx9sh3d36ls9f8p-python3-3.6.6
```
