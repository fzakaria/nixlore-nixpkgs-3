From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 20 -> 20.1
Date: Tue, 23 Oct 2018 22:48:30 +0000
Message-ID: <48915.c432449198@nixpkgs.nixlore.dev>
In-Reply-To: <48915@nixpkgs.nixlore.dev>
References: <48915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48915#issuecomment-432449198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48915&attempt_id=e47a03be-47c5-4f6a-9448-bffe6cec6074)

Attempted: openmpi

The following builds were skipped because they don't evaluate on aarch64-linux: infiniband-diags, opensm

Partial log (click to expand)
```
shrinking /nix/store/apgqxrarfxrin80j6gai7i2j15b43sms-openmpi-3.1.2/lib/libmpi.so.40.10.2
shrinking /nix/store/apgqxrarfxrin80j6gai7i2j15b43sms-openmpi-3.1.2/lib/openmpi/libompi_dbg_msgq.so
shrinking /nix/store/apgqxrarfxrin80j6gai7i2j15b43sms-openmpi-3.1.2/lib/libopen-rte.so.40.10.2
shrinking /nix/store/apgqxrarfxrin80j6gai7i2j15b43sms-openmpi-3.1.2/lib/libopen-pal.so.40.10.2
gzipping man pages under /nix/store/apgqxrarfxrin80j6gai7i2j15b43sms-openmpi-3.1.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/apgqxrarfxrin80j6gai7i2j15b43sms-openmpi-3.1.2/lib  /nix/store/apgqxrarfxrin80j6gai7i2j15b43sms-openmpi-3.1.2/bin
patching script interpreter paths in /nix/store/apgqxrarfxrin80j6gai7i2j15b43sms-openmpi-3.1.2
checking for references to /build in /nix/store/apgqxrarfxrin80j6gai7i2j15b43sms-openmpi-3.1.2...
/nix/store/apgqxrarfxrin80j6gai7i2j15b43sms-openmpi-3.1.2
```
