From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.258 -> 0.10.304
Date: Sun, 14 Oct 2018 15:16:08 +0000
Message-ID: <48417.c429634640@nixpkgs.nixlore.dev>
In-Reply-To: <48417@nixpkgs.nixlore.dev>
References: <48417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48417#issuecomment-429634640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48417&attempt_id=0fa59076-5ecf-41cf-b5ae-9e915087d1e5)

Attempted: jackett

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cr46n6ig9zm2gzmqhcr7ybhqppbk298w-jackett-0.10.304
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cr46n6ig9zm2gzmqhcr7ybhqppbk298w-jackett-0.10.304/bin
patching script interpreter paths in /nix/store/cr46n6ig9zm2gzmqhcr7ybhqppbk298w-jackett-0.10.304
/nix/store/cr46n6ig9zm2gzmqhcr7ybhqppbk298w-jackett-0.10.304/share/jackett-0.10.304/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/cr46n6ig9zm2gzmqhcr7ybhqppbk298w-jackett-0.10.304...
/nix/store/cr46n6ig9zm2gzmqhcr7ybhqppbk298w-jackett-0.10.304
```
