From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl: 2018.3 -> 2018.4
Date: Tue, 20 Nov 2018 04:03:50 +0000
Message-ID: <50826.c440130456@nixpkgs.nixlore.dev>
In-Reply-To: <50826@nixpkgs.nixlore.dev>
References: <50826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50826#issuecomment-440130456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50826&attempt_id=84811f46-0035-46fa-b18a-b31126ef2d9a)

Attempted: batctl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w8idl2dabixfa9cpr6whqybrvbvl6m25-batctl-2018.4
shrinking /nix/store/w8idl2dabixfa9cpr6whqybrvbvl6m25-batctl-2018.4/sbin/batctl
gzipping man pages under /nix/store/w8idl2dabixfa9cpr6whqybrvbvl6m25-batctl-2018.4/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w8idl2dabixfa9cpr6whqybrvbvl6m25-batctl-2018.4/sbin
patching script interpreter paths in /nix/store/w8idl2dabixfa9cpr6whqybrvbvl6m25-batctl-2018.4
checking for references to /build in /nix/store/w8idl2dabixfa9cpr6whqybrvbvl6m25-batctl-2018.4...
moving /nix/store/w8idl2dabixfa9cpr6whqybrvbvl6m25-batctl-2018.4/sbin/* to /nix/store/w8idl2dabixfa9cpr6whqybrvbvl6m25-batctl-2018.4/bin
/nix/store/w8idl2dabixfa9cpr6whqybrvbvl6m25-batctl-2018.4
```
