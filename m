From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twa: 1.5.1 -> 1.6.0
Date: Tue, 23 Oct 2018 17:25:21 +0000
Message-ID: <48900.c432341410@nixpkgs.nixlore.dev>
In-Reply-To: <48900@nixpkgs.nixlore.dev>
References: <48900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48900#issuecomment-432341410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48900&attempt_id=81bc08a9-af75-4127-a7b1-cbad12726391)

Attempted: twa

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j61dq9i888hk0rfdvnid309l210d77yq-twa-1.6.0
gzipping man pages under /nix/store/j61dq9i888hk0rfdvnid309l210d77yq-twa-1.6.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j61dq9i888hk0rfdvnid309l210d77yq-twa-1.6.0/bin
patching script interpreter paths in /nix/store/j61dq9i888hk0rfdvnid309l210d77yq-twa-1.6.0
/nix/store/j61dq9i888hk0rfdvnid309l210d77yq-twa-1.6.0/bin/tscore: interpreter directive changed from "/usr/bin/awk -f" to "/nix/store/h1z344s6hy8pj4qddnpkia8xwjbky48j-gawk-4.2.1/bin/awk -f"
/nix/store/j61dq9i888hk0rfdvnid309l210d77yq-twa-1.6.0/bin/.twa-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/j61dq9i888hk0rfdvnid309l210d77yq-twa-1.6.0...
/nix/store/j61dq9i888hk0rfdvnid309l210d77yq-twa-1.6.0
```
