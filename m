From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twa: 1.5.1 -> 1.6.0
Date: Tue, 23 Oct 2018 17:25:13 +0000
Message-ID: <48900.c432341371@nixpkgs.nixlore.dev>
In-Reply-To: <48900@nixpkgs.nixlore.dev>
References: <48900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48900#issuecomment-432341371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48900&attempt_id=bb1071d0-adb2-4c52-996e-1be0a65844fd)

Attempted: twa

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mnbyfqywlc82bxmnyq3jvcs581a7ps0g-twa-1.6.0
gzipping man pages under /nix/store/mnbyfqywlc82bxmnyq3jvcs581a7ps0g-twa-1.6.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mnbyfqywlc82bxmnyq3jvcs581a7ps0g-twa-1.6.0/bin
patching script interpreter paths in /nix/store/mnbyfqywlc82bxmnyq3jvcs581a7ps0g-twa-1.6.0
/nix/store/mnbyfqywlc82bxmnyq3jvcs581a7ps0g-twa-1.6.0/bin/.twa-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/mnbyfqywlc82bxmnyq3jvcs581a7ps0g-twa-1.6.0/bin/tscore: interpreter directive changed from "/usr/bin/awk -f" to "/nix/store/841x4b8xkshlj4wlwf28y08kqn1hia04-gawk-4.2.1/bin/awk -f"
checking for references to /build in /nix/store/mnbyfqywlc82bxmnyq3jvcs581a7ps0g-twa-1.6.0...
/nix/store/mnbyfqywlc82bxmnyq3jvcs581a7ps0g-twa-1.6.0
```
