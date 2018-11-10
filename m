From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.16.6 -> 0.17.2
Date: Sat, 10 Nov 2018 14:48:09 +0000
Message-ID: <50036.c437588894@nixpkgs.nixlore.dev>
In-Reply-To: <50036@nixpkgs.nixlore.dev>
References: <50036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50036#issuecomment-437588894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50036&attempt_id=b20e9e3f-38b3-4c39-99f8-2894bea32f6a)

Attempted: terragrunt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/idkm1p0bjf20y3v17kl07vy5gjjb9fny-terragrunt-0.17.2-bin
shrinking /nix/store/idkm1p0bjf20y3v17kl07vy5gjjb9fny-terragrunt-0.17.2-bin/bin/.terragrunt-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/idkm1p0bjf20y3v17kl07vy5gjjb9fny-terragrunt-0.17.2-bin/bin
patching script interpreter paths in /nix/store/idkm1p0bjf20y3v17kl07vy5gjjb9fny-terragrunt-0.17.2-bin
checking for references to /build in /nix/store/idkm1p0bjf20y3v17kl07vy5gjjb9fny-terragrunt-0.17.2-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/idkm1p0bjf20y3v17kl07vy5gjjb9fny-terragrunt-0.17.2-bin
```
