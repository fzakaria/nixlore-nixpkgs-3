From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easysnap: init at 2018-10-28
Date: Mon, 29 Oct 2018 19:22:07 +0000
Message-ID: <49347.c434045098@nixpkgs.nixlore.dev>
In-Reply-To: <49347@nixpkgs.nixlore.dev>
References: <49347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49347#issuecomment-434045098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49347&attempt_id=ddbc31ba-8379-44d0-ad32-8913949c5ce6)

Attempted: easysnap

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/izlpvl6kxrz6gdm128nn1f03d7wr0qlx-easysnap-unstable-2018-10-28
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/izlpvl6kxrz6gdm128nn1f03d7wr0qlx-easysnap-unstable-2018-10-28/bin
patching script interpreter paths in /nix/store/izlpvl6kxrz6gdm128nn1f03d7wr0qlx-easysnap-unstable-2018-10-28
/nix/store/izlpvl6kxrz6gdm128nn1f03d7wr0qlx-easysnap-unstable-2018-10-28/bin/easysnap: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/izlpvl6kxrz6gdm128nn1f03d7wr0qlx-easysnap-unstable-2018-10-28/bin/easysnapRecv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/izlpvl6kxrz6gdm128nn1f03d7wr0qlx-easysnap-unstable-2018-10-28...
/nix/store/izlpvl6kxrz6gdm128nn1f03d7wr0qlx-easysnap-unstable-2018-10-28
```
