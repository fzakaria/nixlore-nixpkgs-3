From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.0.6-1 -> 1.1.0-1
Date: Wed, 31 Oct 2018 19:24:24 +0000
Message-ID: <49517.c434816232@nixpkgs.nixlore.dev>
In-Reply-To: <49517@nixpkgs.nixlore.dev>
References: <49517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49517#issuecomment-434816232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49517&attempt_id=11b633b3-b9ed-48c5-9755-c11c72a192cd)

Attempted: protonmail-bridge

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pcd9rqmwjx736lkq4xd8n2ppc1043vd5-protonmail-bridge-1.1.0-1
shrinking /nix/store/pcd9rqmwjx736lkq4xd8n2ppc1043vd5-protonmail-bridge-1.1.0-1/lib/Desktop-Bridge
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pcd9rqmwjx736lkq4xd8n2ppc1043vd5-protonmail-bridge-1.1.0-1/lib  /nix/store/pcd9rqmwjx736lkq4xd8n2ppc1043vd5-protonmail-bridge-1.1.0-1/bin
patching script interpreter paths in /nix/store/pcd9rqmwjx736lkq4xd8n2ppc1043vd5-protonmail-bridge-1.1.0-1
/nix/store/pcd9rqmwjx736lkq4xd8n2ppc1043vd5-protonmail-bridge-1.1.0-1/lib/Desktop-Bridge.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/pcd9rqmwjx736lkq4xd8n2ppc1043vd5-protonmail-bridge-1.1.0-1...
/nix/store/pcd9rqmwjx736lkq4xd8n2ppc1043vd5-protonmail-bridge-1.1.0-1
```
