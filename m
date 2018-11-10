From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkstyle: 8.13 -> 8.14
Date: Sat, 10 Nov 2018 14:42:13 +0000
Message-ID: <50133.c437588546@nixpkgs.nixlore.dev>
In-Reply-To: <50133@nixpkgs.nixlore.dev>
References: <50133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50133#issuecomment-437588546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50133&attempt_id=2001a319-72a3-40c9-b76e-ae7ca3878986)

Attempted: checkstyle

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2174kah8kjdmhlz8hbjgpgs87ndw6zrb-checkstyle-8.14
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2174kah8kjdmhlz8hbjgpgs87ndw6zrb-checkstyle-8.14/bin
patching script interpreter paths in /nix/store/2174kah8kjdmhlz8hbjgpgs87ndw6zrb-checkstyle-8.14
checking for references to /build in /nix/store/2174kah8kjdmhlz8hbjgpgs87ndw6zrb-checkstyle-8.14...
/nix/store/2174kah8kjdmhlz8hbjgpgs87ndw6zrb-checkstyle-8.14
```
