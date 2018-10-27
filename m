From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openjpeg Patching CVE-2018-7648
Date: Sat, 27 Oct 2018 14:10:49 +0000
Message-ID: <49262.c433623724@nixpkgs.nixlore.dev>
In-Reply-To: <49262@nixpkgs.nixlore.dev>
References: <49262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49262#issuecomment-433623724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49262&attempt_id=ad5ba593-1d13-4116-ba96-8a529e3e031b)

Attempted: openjpeg

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kdxjib64m6g4sgd0hwg36gh9par6lhmy-openjpeg-2.3.0/lib  /nix/store/kdxjib64m6g4sgd0hwg36gh9par6lhmy-openjpeg-2.3.0/bin
patching script interpreter paths in /nix/store/kdxjib64m6g4sgd0hwg36gh9par6lhmy-openjpeg-2.3.0
checking for references to /build in /nix/store/kdxjib64m6g4sgd0hwg36gh9par6lhmy-openjpeg-2.3.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/g57yijqrpv2lwq6qgrp9a2fiqip5593v-openjpeg-2.3.0-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g57yijqrpv2lwq6qgrp9a2fiqip5593v-openjpeg-2.3.0-dev/lib
patching script interpreter paths in /nix/store/g57yijqrpv2lwq6qgrp9a2fiqip5593v-openjpeg-2.3.0-dev
checking for references to /build in /nix/store/g57yijqrpv2lwq6qgrp9a2fiqip5593v-openjpeg-2.3.0-dev...
/nix/store/kdxjib64m6g4sgd0hwg36gh9par6lhmy-openjpeg-2.3.0
```
