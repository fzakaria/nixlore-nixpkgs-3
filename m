From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.15 -> 4.16
Date: Tue, 17 Apr 2018 13:40:02 +0000
Message-ID: <39052.c381996009@nixpkgs.nixlore.dev>
In-Reply-To: <39052@nixpkgs.nixlore.dev>
References: <39052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39052#issuecomment-381996009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39052&attempt_id=99e76c19-fa4a-475a-9226-9e5942c9587d)

Attempted: ethtool

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mcfr95ql3c99g6mj8nkxfpsix69lnf5m-ethtool-4.16
shrinking /nix/store/mcfr95ql3c99g6mj8nkxfpsix69lnf5m-ethtool-4.16/sbin/ethtool
gzipping man pages under /nix/store/mcfr95ql3c99g6mj8nkxfpsix69lnf5m-ethtool-4.16/share/man/
strip is /nix/store/65ir27a74jycbnjfn1w6n5z701js27di-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mcfr95ql3c99g6mj8nkxfpsix69lnf5m-ethtool-4.16/sbin
patching script interpreter paths in /nix/store/mcfr95ql3c99g6mj8nkxfpsix69lnf5m-ethtool-4.16
checking for references to /build in /nix/store/mcfr95ql3c99g6mj8nkxfpsix69lnf5m-ethtool-4.16...
moving /nix/store/mcfr95ql3c99g6mj8nkxfpsix69lnf5m-ethtool-4.16/sbin/* to /nix/store/mcfr95ql3c99g6mj8nkxfpsix69lnf5m-ethtool-4.16/bin
/nix/store/mcfr95ql3c99g6mj8nkxfpsix69lnf5m-ethtool-4.16
```
