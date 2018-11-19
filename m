From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpart: 1.0.0 -> 1.1.0
Date: Mon, 19 Nov 2018 19:05:15 +0000
Message-ID: <50770.c440005952@nixpkgs.nixlore.dev>
In-Reply-To: <50770@nixpkgs.nixlore.dev>
References: <50770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50770#issuecomment-440005952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50770&attempt_id=2344f107-c790-49f5-8c74-05d29acf34ef)

Attempted: fpart

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4c2lj93wlz1yb0bi8vnbvrk1hf2anqv9-fpart-1.1.0
shrinking /nix/store/4c2lj93wlz1yb0bi8vnbvrk1hf2anqv9-fpart-1.1.0/bin/fpart
gzipping man pages under /nix/store/4c2lj93wlz1yb0bi8vnbvrk1hf2anqv9-fpart-1.1.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4c2lj93wlz1yb0bi8vnbvrk1hf2anqv9-fpart-1.1.0/bin
patching script interpreter paths in /nix/store/4c2lj93wlz1yb0bi8vnbvrk1hf2anqv9-fpart-1.1.0
/nix/store/4c2lj93wlz1yb0bi8vnbvrk1hf2anqv9-fpart-1.1.0/bin/fpsync: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4c2lj93wlz1yb0bi8vnbvrk1hf2anqv9-fpart-1.1.0...
/nix/store/4c2lj93wlz1yb0bi8vnbvrk1hf2anqv9-fpart-1.1.0
```
