From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.365 -> 0.10.420
Date: Fri, 09 Nov 2018 22:27:43 +0000
Message-ID: <50077.c437514755@nixpkgs.nixlore.dev>
In-Reply-To: <50077@nixpkgs.nixlore.dev>
References: <50077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50077#issuecomment-437514755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50077&attempt_id=b1aabff8-2ec2-4cfc-9be1-28686ddf2605)

Attempted: jackett

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hibmm6w8bf2nl0wcj4sp9y0m6nnakdrf-jackett-0.10.420
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hibmm6w8bf2nl0wcj4sp9y0m6nnakdrf-jackett-0.10.420/bin
patching script interpreter paths in /nix/store/hibmm6w8bf2nl0wcj4sp9y0m6nnakdrf-jackett-0.10.420
/nix/store/hibmm6w8bf2nl0wcj4sp9y0m6nnakdrf-jackett-0.10.420/share/jackett-0.10.420/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hibmm6w8bf2nl0wcj4sp9y0m6nnakdrf-jackett-0.10.420...
/nix/store/hibmm6w8bf2nl0wcj4sp9y0m6nnakdrf-jackett-0.10.420
```
