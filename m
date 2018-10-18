From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.5.0 -> 1.5.1
Date: Thu, 18 Oct 2018 16:33:55 +0000
Message-ID: <48671.c431077207@nixpkgs.nixlore.dev>
In-Reply-To: <48671@nixpkgs.nixlore.dev>
References: <48671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48671#issuecomment-431077207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48671&attempt_id=bf360308-37e5-42d6-b56c-c5db561993c0)

Attempted: imlib2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qc507rv7ifbyiz09vcsz06pjqkjisiw4-imlib2-1.5.1/lib
patching script interpreter paths in /nix/store/qc507rv7ifbyiz09vcsz06pjqkjisiw4-imlib2-1.5.1
checking for references to /build in /nix/store/qc507rv7ifbyiz09vcsz06pjqkjisiw4-imlib2-1.5.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/5836pm3b19kar0fqffh1lmd4yz2fqpsr-imlib2-1.5.1-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5836pm3b19kar0fqffh1lmd4yz2fqpsr-imlib2-1.5.1-dev/lib  /nix/store/5836pm3b19kar0fqffh1lmd4yz2fqpsr-imlib2-1.5.1-dev/bin
patching script interpreter paths in /nix/store/5836pm3b19kar0fqffh1lmd4yz2fqpsr-imlib2-1.5.1-dev
/nix/store/5836pm3b19kar0fqffh1lmd4yz2fqpsr-imlib2-1.5.1-dev/bin/imlib2-config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5836pm3b19kar0fqffh1lmd4yz2fqpsr-imlib2-1.5.1-dev...
/nix/store/zkygq6w04crn702bkr6dm9h5hfgyb7vw-imlib2-1.5.1-bin
```
