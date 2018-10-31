From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: adding patch for CVE-2018-7648
Date: Wed, 31 Oct 2018 18:42:05 +0000
Message-ID: <49542.c434802328@nixpkgs.nixlore.dev>
In-Reply-To: <49542@nixpkgs.nixlore.dev>
References: <49542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49542#issuecomment-434802328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49542&attempt_id=db0ea6b9-5ad2-44ce-b490-8d753e85a78c)

Attempted: openjpeg

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mgq20q9sdvms9hrz4gi335xi6q1jpd5r-openjpeg-2.3.0/lib  /nix/store/mgq20q9sdvms9hrz4gi335xi6q1jpd5r-openjpeg-2.3.0/bin
patching script interpreter paths in /nix/store/mgq20q9sdvms9hrz4gi335xi6q1jpd5r-openjpeg-2.3.0
checking for references to /build in /nix/store/mgq20q9sdvms9hrz4gi335xi6q1jpd5r-openjpeg-2.3.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/y8gchgvr7waqaxisn94s85d0lis0dyxi-openjpeg-2.3.0-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y8gchgvr7waqaxisn94s85d0lis0dyxi-openjpeg-2.3.0-dev/lib
patching script interpreter paths in /nix/store/y8gchgvr7waqaxisn94s85d0lis0dyxi-openjpeg-2.3.0-dev
checking for references to /build in /nix/store/y8gchgvr7waqaxisn94s85d0lis0dyxi-openjpeg-2.3.0-dev...
/nix/store/mgq20q9sdvms9hrz4gi335xi6q1jpd5r-openjpeg-2.3.0
```
