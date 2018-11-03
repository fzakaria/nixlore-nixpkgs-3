From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bpftrace: init at unstable-2018-10-27
Date: Sat, 03 Nov 2018 11:45:05 +0000
Message-ID: <48496.c435581497@nixpkgs.nixlore.dev>
In-Reply-To: <48496@nixpkgs.nixlore.dev>
References: <48496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48496#issuecomment-435581497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48496&attempt_id=3ca0818e-ce61-4566-8465-d869f0bc0664)

Attempted: linuxPackages_hardened.bpftrace

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/8gklv09nyd52kjdwcdwmcbcgwaw4ph5p-bpftrace-unstable-2018-10-27/man to /nix/store/8gklv09nyd52kjdwcdwmcbcgwaw4ph5p-bpftrace-unstable-2018-10-27/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/8gklv09nyd52kjdwcdwmcbcgwaw4ph5p-bpftrace-unstable-2018-10-27
shrinking /nix/store/8gklv09nyd52kjdwcdwmcbcgwaw4ph5p-bpftrace-unstable-2018-10-27/bin/bpftrace
gzipping man pages under /nix/store/8gklv09nyd52kjdwcdwmcbcgwaw4ph5p-bpftrace-unstable-2018-10-27/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8gklv09nyd52kjdwcdwmcbcgwaw4ph5p-bpftrace-unstable-2018-10-27/bin
patching script interpreter paths in /nix/store/8gklv09nyd52kjdwcdwmcbcgwaw4ph5p-bpftrace-unstable-2018-10-27
checking for references to /build in /nix/store/8gklv09nyd52kjdwcdwmcbcgwaw4ph5p-bpftrace-unstable-2018-10-27...
/nix/store/8gklv09nyd52kjdwcdwmcbcgwaw4ph5p-bpftrace-unstable-2018-10-27
```
