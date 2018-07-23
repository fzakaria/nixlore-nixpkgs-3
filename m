From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci-cli: 2018-05-12 -> 0.1.0
Date: Mon, 23 Jul 2018 07:53:08 +0000
Message-ID: <44000.c406971460@nixpkgs.nixlore.dev>
In-Reply-To: <44000@nixpkgs.nixlore.dev>
References: <44000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44000#issuecomment-406971460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44000&attempt_id=ee62809a-bdba-409e-9ed8-a63b76fd2ec7)

Attempted: circleci-cli

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rmhqpak9ih96d7kyvnhvhdv90cp4hlyf-circleci-cli-0.1.0
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rmhqpak9ih96d7kyvnhvhdv90cp4hlyf-circleci-cli-0.1.0/bin
patching script interpreter paths in /nix/store/rmhqpak9ih96d7kyvnhvhdv90cp4hlyf-circleci-cli-0.1.0
/nix/store/rmhqpak9ih96d7kyvnhvhdv90cp4hlyf-circleci-cli-0.1.0/bin/circleci: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/rmhqpak9ih96d7kyvnhvhdv90cp4hlyf-circleci-cli-0.1.0...
/nix/store/rmhqpak9ih96d7kyvnhvhdv90cp4hlyf-circleci-cli-0.1.0
```
