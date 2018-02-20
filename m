From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Xjump: init at 2.9.3
Date: Tue, 20 Feb 2018 09:56:42 +0000
Message-ID: <34706.c366925870@nixpkgs.nixlore.dev>
In-Reply-To: <34706@nixpkgs.nixlore.dev>
References: <34706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34706#issuecomment-366925870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34706&attempt_id=a233e1df-41cf-4476-bda5-8284127aae38)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2p1dl2q8gcwzrxwkqhqxd5fwgp9bvrci-xjump-2.9.3
shrinking /nix/store/2p1dl2q8gcwzrxwkqhqxd5fwgp9bvrci-xjump-2.9.3/bin/xjump
gzipping man pages under /nix/store/2p1dl2q8gcwzrxwkqhqxd5fwgp9bvrci-xjump-2.9.3/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2p1dl2q8gcwzrxwkqhqxd5fwgp9bvrci-xjump-2.9.3/bin
patching script interpreter paths in /nix/store/2p1dl2q8gcwzrxwkqhqxd5fwgp9bvrci-xjump-2.9.3
checking for references to /build in /nix/store/2p1dl2q8gcwzrxwkqhqxd5fwgp9bvrci-xjump-2.9.3...
/nix/store/2p1dl2q8gcwzrxwkqhqxd5fwgp9bvrci-xjump-2.9.3
```
