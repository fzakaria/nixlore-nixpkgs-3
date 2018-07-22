From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpid: 2.0.29 -> 2.0.30
Date: Sun, 22 Jul 2018 03:38:10 +0000
Message-ID: <43949.c406838691@nixpkgs.nixlore.dev>
In-Reply-To: <43949@nixpkgs.nixlore.dev>
References: <43949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43949#issuecomment-406838691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43949&attempt_id=d1b32514-7a63-4497-af74-0530444905bf)

Attempted: acpid

Partial log (click to expand)
```
shrinking /nix/store/wsspggaakysr4r9nfwjylsqizf3j7gxd-acpid-2.0.30/bin/acpi_listen
shrinking /nix/store/wsspggaakysr4r9nfwjylsqizf3j7gxd-acpid-2.0.30/sbin/acpid
shrinking /nix/store/wsspggaakysr4r9nfwjylsqizf3j7gxd-acpid-2.0.30/sbin/kacpimon
gzipping man pages under /nix/store/wsspggaakysr4r9nfwjylsqizf3j7gxd-acpid-2.0.30/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wsspggaakysr4r9nfwjylsqizf3j7gxd-acpid-2.0.30/bin  /nix/store/wsspggaakysr4r9nfwjylsqizf3j7gxd-acpid-2.0.30/sbin
patching script interpreter paths in /nix/store/wsspggaakysr4r9nfwjylsqizf3j7gxd-acpid-2.0.30
checking for references to /build in /nix/store/wsspggaakysr4r9nfwjylsqizf3j7gxd-acpid-2.0.30...
moving /nix/store/wsspggaakysr4r9nfwjylsqizf3j7gxd-acpid-2.0.30/sbin/* to /nix/store/wsspggaakysr4r9nfwjylsqizf3j7gxd-acpid-2.0.30/bin
/nix/store/wsspggaakysr4r9nfwjylsqizf3j7gxd-acpid-2.0.30
```
