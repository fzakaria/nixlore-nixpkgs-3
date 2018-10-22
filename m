From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jackett: 0.10.304 -> 0.10.365
Date: Mon, 22 Oct 2018 18:53:30 +0000
Message-ID: <48821.c431935891@nixpkgs.nixlore.dev>
In-Reply-To: <48821@nixpkgs.nixlore.dev>
References: <48821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48821#issuecomment-431935891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48821&attempt_id=cb317cd2-1287-47e2-ba99-19bf3d89b298)

Attempted: jackett

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/grp9l0cis8349ypq04qv8s46kvdg0xrx-jackett-0.10.365
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/grp9l0cis8349ypq04qv8s46kvdg0xrx-jackett-0.10.365/bin
patching script interpreter paths in /nix/store/grp9l0cis8349ypq04qv8s46kvdg0xrx-jackett-0.10.365
/nix/store/grp9l0cis8349ypq04qv8s46kvdg0xrx-jackett-0.10.365/share/jackett-0.10.365/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/grp9l0cis8349ypq04qv8s46kvdg0xrx-jackett-0.10.365...
/nix/store/grp9l0cis8349ypq04qv8s46kvdg0xrx-jackett-0.10.365
```
