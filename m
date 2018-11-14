From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motion: 4.1.1 -> 4.2
Date: Wed, 14 Nov 2018 17:52:54 +0000
Message-ID: <50339.c438755872@nixpkgs.nixlore.dev>
In-Reply-To: <50339@nixpkgs.nixlore.dev>
References: <50339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50339#issuecomment-438755872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50339&attempt_id=ada8f1d7-091b-4b13-9711-b8ad769e9f5f)

Attempted: motion

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zpzvv4sgpifqsdn8418w1f03nzmm8rij-motion-4.2
shrinking /nix/store/zpzvv4sgpifqsdn8418w1f03nzmm8rij-motion-4.2/bin/motion
gzipping man pages under /nix/store/zpzvv4sgpifqsdn8418w1f03nzmm8rij-motion-4.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zpzvv4sgpifqsdn8418w1f03nzmm8rij-motion-4.2/bin
patching script interpreter paths in /nix/store/zpzvv4sgpifqsdn8418w1f03nzmm8rij-motion-4.2
/nix/store/zpzvv4sgpifqsdn8418w1f03nzmm8rij-motion-4.2/share/motion/examples/motion.init-Debian: interpreter directive changed from " /bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/zpzvv4sgpifqsdn8418w1f03nzmm8rij-motion-4.2/share/motion/examples/motion.init-FreeBSD.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zpzvv4sgpifqsdn8418w1f03nzmm8rij-motion-4.2...
/nix/store/zpzvv4sgpifqsdn8418w1f03nzmm8rij-motion-4.2
```
