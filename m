From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.2-P2 -> 9.12.3
Date: Sat, 10 Nov 2018 16:49:59 +0000
Message-ID: <50189.c437597719@nixpkgs.nixlore.dev>
In-Reply-To: <50189@nixpkgs.nixlore.dev>
References: <50189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50189#issuecomment-437597719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50189&attempt_id=12ccaa6c-10f3-47ec-8f54-29f8f4c3b5b0)

Attempted: bind

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f190nxr6gv6r6j58qcc8gmi14wkk3q9a-bind-9.12.3-dnsutils/bin
patching script interpreter paths in /nix/store/f190nxr6gv6r6j58qcc8gmi14wkk3q9a-bind-9.12.3-dnsutils
checking for references to /build in /nix/store/f190nxr6gv6r6j58qcc8gmi14wkk3q9a-bind-9.12.3-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/z21pic7mqvp2mmwaffsgpfygv750vf95-bind-9.12.3-host
shrinking /nix/store/z21pic7mqvp2mmwaffsgpfygv750vf95-bind-9.12.3-host/bin/host
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z21pic7mqvp2mmwaffsgpfygv750vf95-bind-9.12.3-host/bin
patching script interpreter paths in /nix/store/z21pic7mqvp2mmwaffsgpfygv750vf95-bind-9.12.3-host
checking for references to /build in /nix/store/z21pic7mqvp2mmwaffsgpfygv750vf95-bind-9.12.3-host...
```
