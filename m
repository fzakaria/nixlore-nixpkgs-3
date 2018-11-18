From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.uranium: 3.4.1 -> 3.5.1
Date: Sun, 18 Nov 2018 12:51:08 +0000
Message-ID: <50584.c439690533@nixpkgs.nixlore.dev>
In-Reply-To: <50584@nixpkgs.nixlore.dev>
References: <50584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50584#issuecomment-439690533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50584&attempt_id=7a4db979-8a3a-47f4-8bd0-2c53e400e91e)

Attempted: python36Packages.uranium

Partial log (click to expand)
```
-- Installing: /nix/store/8fdqf96hnjj7m21ssc37gkxr407fdcqd-python3.6-uranium-3.5.1/lib/uranium/plugins/Views/SimpleView/__init__.py
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8fdqf96hnjj7m21ssc37gkxr407fdcqd-python3.6-uranium-3.5.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8fdqf96hnjj7m21ssc37gkxr407fdcqd-python3.6-uranium-3.5.1/lib
patching script interpreter paths in /nix/store/8fdqf96hnjj7m21ssc37gkxr407fdcqd-python3.6-uranium-3.5.1
checking for references to /build in /nix/store/8fdqf96hnjj7m21ssc37gkxr407fdcqd-python3.6-uranium-3.5.1...
postPatchMkspecs
/nix/store/8fdqf96hnjj7m21ssc37gkxr407fdcqd-python3.6-uranium-3.5.1
```
