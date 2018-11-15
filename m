From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.1.0 -> 3.2.0
Date: Thu, 15 Nov 2018 22:02:05 +0000
Message-ID: <50406.c439206296@nixpkgs.nixlore.dev>
In-Reply-To: <50406@nixpkgs.nixlore.dev>
References: <50406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50406#issuecomment-439206296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50406&attempt_id=7996f839-a7a5-4e5a-b5e0-27e3d2818957)

Attempted: sops

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gp0cdw30gp1rwhj09aapfbn4fnx4rz9v-sops-3.2.0-bin
shrinking /nix/store/gp0cdw30gp1rwhj09aapfbn4fnx4rz9v-sops-3.2.0-bin/bin/sops
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gp0cdw30gp1rwhj09aapfbn4fnx4rz9v-sops-3.2.0-bin/bin
patching script interpreter paths in /nix/store/gp0cdw30gp1rwhj09aapfbn4fnx4rz9v-sops-3.2.0-bin
checking for references to /build in /nix/store/gp0cdw30gp1rwhj09aapfbn4fnx4rz9v-sops-3.2.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/gp0cdw30gp1rwhj09aapfbn4fnx4rz9v-sops-3.2.0-bin
```
