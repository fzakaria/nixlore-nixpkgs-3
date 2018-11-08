From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigrok-cli: 0.7.0 -> 0.7.1
Date: Thu, 08 Nov 2018 22:22:50 +0000
Message-ID: <49949.c437177726@nixpkgs.nixlore.dev>
In-Reply-To: <49949@nixpkgs.nixlore.dev>
References: <49949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49949#issuecomment-437177726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49949&attempt_id=b40970f6-ad27-470c-a939-0cf8b14bd221)

Attempted: sigrok-cli

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ddlljlxmgz4qdmwxjn80ij4f4szh1mif-sigrok-cli-0.7.1
shrinking /nix/store/ddlljlxmgz4qdmwxjn80ij4f4szh1mif-sigrok-cli-0.7.1/bin/sigrok-cli
gzipping man pages under /nix/store/ddlljlxmgz4qdmwxjn80ij4f4szh1mif-sigrok-cli-0.7.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ddlljlxmgz4qdmwxjn80ij4f4szh1mif-sigrok-cli-0.7.1/bin
patching script interpreter paths in /nix/store/ddlljlxmgz4qdmwxjn80ij4f4szh1mif-sigrok-cli-0.7.1
checking for references to /build in /nix/store/ddlljlxmgz4qdmwxjn80ij4f4szh1mif-sigrok-cli-0.7.1...
/nix/store/ddlljlxmgz4qdmwxjn80ij4f4szh1mif-sigrok-cli-0.7.1
```
