From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: 0.3.1 -> 0.3.4
Date: Tue, 19 Jun 2018 11:14:22 +0000
Message-ID: <42219.c398363050@nixpkgs.nixlore.dev>
In-Reply-To: <42219@nixpkgs.nixlore.dev>
References: <42219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42219#issuecomment-398363050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42219&attempt_id=afbbc321-5dd6-412b-ae91-9ae952d8be63)

Attempted: nix-pin

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0wjbsd73g9a4iy6jp45zd6d3iqwrxy61-nix-pin-0.3.4
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0wjbsd73g9a4iy6jp45zd6d3iqwrxy61-nix-pin-0.3.4/bin
patching script interpreter paths in /nix/store/0wjbsd73g9a4iy6jp45zd6d3iqwrxy61-nix-pin-0.3.4
/nix/store/0wjbsd73g9a4iy6jp45zd6d3iqwrxy61-nix-pin-0.3.4/bin/.nix-pin-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/f9blpha8fjrvvrrws3pqkh9ans3i5889-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/0wjbsd73g9a4iy6jp45zd6d3iqwrxy61-nix-pin-0.3.4...
/nix/store/0wjbsd73g9a4iy6jp45zd6d3iqwrxy61-nix-pin-0.3.4
```
