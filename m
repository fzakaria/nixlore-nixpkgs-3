From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.6.1 -> 2.8
Date: Sun, 18 Nov 2018 11:33:37 +0000
Message-ID: <50574.c439685931@nixpkgs.nixlore.dev>
In-Reply-To: <50574@nixpkgs.nixlore.dev>
References: <50574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50574#issuecomment-439685931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50574&attempt_id=dcf18e4e-53c8-497f-9cc8-bf4867a7dc6f)

Attempted: rednotebook

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n27zgc18rz2ab10hwr4cimkmpcmsigmx-rednotebook-2.8
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n27zgc18rz2ab10hwr4cimkmpcmsigmx-rednotebook-2.8/lib  /nix/store/n27zgc18rz2ab10hwr4cimkmpcmsigmx-rednotebook-2.8/bin
patching script interpreter paths in /nix/store/n27zgc18rz2ab10hwr4cimkmpcmsigmx-rednotebook-2.8
checking for references to /build in /nix/store/n27zgc18rz2ab10hwr4cimkmpcmsigmx-rednotebook-2.8...
wrapping `/nix/store/n27zgc18rz2ab10hwr4cimkmpcmsigmx-rednotebook-2.8/bin/rednotebook'...
/nix/store/n27zgc18rz2ab10hwr4cimkmpcmsigmx-rednotebook-2.8
```
