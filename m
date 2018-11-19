From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180910 -> 20181008
Date: Mon, 19 Nov 2018 21:54:29 +0000
Message-ID: <50792.c440055387@nixpkgs.nixlore.dev>
In-Reply-To: <50792@nixpkgs.nixlore.dev>
References: <50792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50792#issuecomment-440055387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50792&attempt_id=fd455434-64af-4066-af07-b82a2e4c38ef)

Attempted: closurecompiler

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dgwf9vlagc8vybcip5xnn39fsx8cg471-closure-compiler-20181008
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dgwf9vlagc8vybcip5xnn39fsx8cg471-closure-compiler-20181008/bin
patching script interpreter paths in /nix/store/dgwf9vlagc8vybcip5xnn39fsx8cg471-closure-compiler-20181008
checking for references to /build in /nix/store/dgwf9vlagc8vybcip5xnn39fsx8cg471-closure-compiler-20181008...
/nix/store/dgwf9vlagc8vybcip5xnn39fsx8cg471-closure-compiler-20181008
```
