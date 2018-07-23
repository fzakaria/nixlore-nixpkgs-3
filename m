From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: 0.11.2 -> 0.11.3
Date: Mon, 23 Jul 2018 05:03:12 +0000
Message-ID: <43996.c406940083@nixpkgs.nixlore.dev>
In-Reply-To: <43996@nixpkgs.nixlore.dev>
References: <43996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43996#issuecomment-406940083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43996&attempt_id=1704524c-075f-429d-839d-f4dc2ddc57f1)

Attempted: refind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/s623zmfddmxc9xm9vxf7s82xy5vas24g-refind-0.11.3
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s623zmfddmxc9xm9vxf7s82xy5vas24g-refind-0.11.3/bin
patching script interpreter paths in /nix/store/s623zmfddmxc9xm9vxf7s82xy5vas24g-refind-0.11.3
/nix/store/s623zmfddmxc9xm9vxf7s82xy5vas24g-refind-0.11.3/bin/refind-mvrefind: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/bash"
/nix/store/s623zmfddmxc9xm9vxf7s82xy5vas24g-refind-0.11.3/bin/refind-mkrlconf: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/bash"
/nix/store/s623zmfddmxc9xm9vxf7s82xy5vas24g-refind-0.11.3/bin/refind-install: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/bash"
/nix/store/s623zmfddmxc9xm9vxf7s82xy5vas24g-refind-0.11.3/bin/refind-mkfont: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/s623zmfddmxc9xm9vxf7s82xy5vas24g-refind-0.11.3...
/nix/store/s623zmfddmxc9xm9vxf7s82xy5vas24g-refind-0.11.3
```
