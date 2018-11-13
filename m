From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autospotting: init at unstable-2018-11-17
Date: Tue, 13 Nov 2018 14:48:05 +0000
Message-ID: <50313.c438291934@nixpkgs.nixlore.dev>
In-Reply-To: <50313@nixpkgs.nixlore.dev>
References: <50313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50313#issuecomment-438291934
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50313&attempt_id=e4307c5f-6701-4f84-9276-b7cc8f78b9d8)

Attempted: autospotting

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hasfkd2v77qw9943p568ph9dbhk78dcz-AutoSpotting-unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587-bin
shrinking /nix/store/hasfkd2v77qw9943p568ph9dbhk78dcz-AutoSpotting-unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587-bin/bin/AutoSpotting
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hasfkd2v77qw9943p568ph9dbhk78dcz-AutoSpotting-unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587-bin/bin
patching script interpreter paths in /nix/store/hasfkd2v77qw9943p568ph9dbhk78dcz-AutoSpotting-unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587-bin
checking for references to /build in /nix/store/hasfkd2v77qw9943p568ph9dbhk78dcz-AutoSpotting-unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/hasfkd2v77qw9943p568ph9dbhk78dcz-AutoSpotting-unstable-acbadb09a0ab2c2d3f5dcc984594f65d7904d587-bin
```
