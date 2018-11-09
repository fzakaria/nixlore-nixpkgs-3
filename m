From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lynis: 2.6.9 -> 2.7.0
Date: Fri, 09 Nov 2018 18:09:15 +0000
Message-ID: <50045.c437445438@nixpkgs.nixlore.dev>
In-Reply-To: <50045@nixpkgs.nixlore.dev>
References: <50045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50045#issuecomment-437445438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50045&attempt_id=38086dd5-0d35-4460-861d-242172a1c538)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2692qxa68mv3gqqnfx8symzj12vps0hq-lynis-2.7.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2692qxa68mv3gqqnfx8symzj12vps0hq-lynis-2.7.0/bin
patching script interpreter paths in /nix/store/2692qxa68mv3gqqnfx8symzj12vps0hq-lynis-2.7.0
/nix/store/2692qxa68mv3gqqnfx8symzj12vps0hq-lynis-2.7.0/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2692qxa68mv3gqqnfx8symzj12vps0hq-lynis-2.7.0...
/nix/store/2692qxa68mv3gqqnfx8symzj12vps0hq-lynis-2.7.0
```
