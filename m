From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easysnap: init at 2018-10-28
Date: Thu, 01 Nov 2018 19:23:46 +0000
Message-ID: <49347.c435156300@nixpkgs.nixlore.dev>
In-Reply-To: <49347@nixpkgs.nixlore.dev>
References: <49347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49347#issuecomment-435156300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49347&attempt_id=c89d8b7b-c3c2-4cf8-892b-7b2e3a12781c)

Attempted: easysnap

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4vb77xmvid41swsj7dndiyydnbbhhdjx-easysnap-unstable-2018-10-28
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4vb77xmvid41swsj7dndiyydnbbhhdjx-easysnap-unstable-2018-10-28/bin
patching script interpreter paths in /nix/store/4vb77xmvid41swsj7dndiyydnbbhhdjx-easysnap-unstable-2018-10-28
/nix/store/4vb77xmvid41swsj7dndiyydnbbhhdjx-easysnap-unstable-2018-10-28/bin/easysnap: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/4vb77xmvid41swsj7dndiyydnbbhhdjx-easysnap-unstable-2018-10-28/bin/easysnapRecv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/4vb77xmvid41swsj7dndiyydnbbhhdjx-easysnap-unstable-2018-10-28...
/nix/store/4vb77xmvid41swsj7dndiyydnbbhhdjx-easysnap-unstable-2018-10-28
```
