From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiver: init at 3.0.0
Date: Fri, 09 Nov 2018 15:46:00 +0000
Message-ID: <49956.c437399969@nixpkgs.nixlore.dev>
In-Reply-To: <49956@nixpkgs.nixlore.dev>
References: <49956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49956#issuecomment-437399969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49956&attempt_id=2b397845-cbfe-4cba-9e4b-c7cca0fd88df)

Attempted: archiver

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f5hdh6zigf4vsds8bgb71s5br22syqr7-archiver-3.0.0-bin
shrinking /nix/store/f5hdh6zigf4vsds8bgb71s5br22syqr7-archiver-3.0.0-bin/bin/arc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f5hdh6zigf4vsds8bgb71s5br22syqr7-archiver-3.0.0-bin/bin
patching script interpreter paths in /nix/store/f5hdh6zigf4vsds8bgb71s5br22syqr7-archiver-3.0.0-bin
checking for references to /build in /nix/store/f5hdh6zigf4vsds8bgb71s5br22syqr7-archiver-3.0.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/f5hdh6zigf4vsds8bgb71s5br22syqr7-archiver-3.0.0-bin
```
