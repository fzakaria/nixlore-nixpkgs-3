From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grv: 0.2.0 -> 0.3.0
Date: Wed, 31 Oct 2018 16:13:28 +0000
Message-ID: <49524.c434749454@nixpkgs.nixlore.dev>
In-Reply-To: <49524@nixpkgs.nixlore.dev>
References: <49524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49524#issuecomment-434749454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49524&attempt_id=017a9d64-8d54-4472-bd68-c0e8a2bd32f3)

Attempted: gitAndTools.grv

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h7m2nw96frg7ccsrkxz3azp4y2cj7kqc-grv-0.3.0-bin
shrinking /nix/store/h7m2nw96frg7ccsrkxz3azp4y2cj7kqc-grv-0.3.0-bin/bin/grv
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h7m2nw96frg7ccsrkxz3azp4y2cj7kqc-grv-0.3.0-bin/bin
patching script interpreter paths in /nix/store/h7m2nw96frg7ccsrkxz3azp4y2cj7kqc-grv-0.3.0-bin
checking for references to /build in /nix/store/h7m2nw96frg7ccsrkxz3azp4y2cj7kqc-grv-0.3.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/h7m2nw96frg7ccsrkxz3azp4y2cj7kqc-grv-0.3.0-bin
```
