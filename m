From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tootle: 0.1.5 -> 0.2.0
Date: Sat, 03 Nov 2018 02:21:27 +0000
Message-ID: <49665.c435553293@nixpkgs.nixlore.dev>
In-Reply-To: <49665@nixpkgs.nixlore.dev>
References: <49665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49665#issuecomment-435553293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49665&attempt_id=1cd6670a-5c69-49f8-90fd-6d57857cb4b7)

Attempted: tootle

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/kd2cbwnc7897vbfyplmp92rcjlhji7q7-tootle-0.2.0/bin/com.github.bleakgrey.tootle
shrinking RPATHs of ELF executables and libraries in /nix/store/kd2cbwnc7897vbfyplmp92rcjlhji7q7-tootle-0.2.0
shrinking /nix/store/kd2cbwnc7897vbfyplmp92rcjlhji7q7-tootle-0.2.0/bin/.com.github.bleakgrey.tootle-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kd2cbwnc7897vbfyplmp92rcjlhji7q7-tootle-0.2.0/bin
patching script interpreter paths in /nix/store/kd2cbwnc7897vbfyplmp92rcjlhji7q7-tootle-0.2.0
checking for references to /build in /nix/store/kd2cbwnc7897vbfyplmp92rcjlhji7q7-tootle-0.2.0...
/nix/store/kd2cbwnc7897vbfyplmp92rcjlhji7q7-tootle-0.2.0
```
