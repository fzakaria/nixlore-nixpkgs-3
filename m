From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] percona-toolkit: 3.0.11 -> 3.0.12
Date: Thu, 01 Nov 2018 17:19:50 +0000
Message-ID: <47963.c435116082@nixpkgs.nixlore.dev>
In-Reply-To: <47963@nixpkgs.nixlore.dev>
References: <47963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47963#issuecomment-435116082
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47963&attempt_id=c058e87e-492d-453c-adee-42527a9ef372)

Attempted: perlPackages.PerconaToolkit

Partial log (click to expand)
```
Installing /nix/store/58jblb5b6p2ncmlw7gd969kgwz49fl6a-perl5.28.0-Percona-Toolkit-3.0.12/bin/pt-ioprofile
Installing /nix/store/58jblb5b6p2ncmlw7gd969kgwz49fl6a-perl5.28.0-Percona-Toolkit-3.0.12/bin/pt-deadlock-logger
Installing /nix/store/58jblb5b6p2ncmlw7gd969kgwz49fl6a-perl5.28.0-Percona-Toolkit-3.0.12/bin/pt-fifo-split
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/58jblb5b6p2ncmlw7gd969kgwz49fl6a-perl5.28.0-Percona-Toolkit-3.0.12
gzipping man pages under /nix/store/58jblb5b6p2ncmlw7gd969kgwz49fl6a-perl5.28.0-Percona-Toolkit-3.0.12/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/58jblb5b6p2ncmlw7gd969kgwz49fl6a-perl5.28.0-Percona-Toolkit-3.0.12/lib  /nix/store/58jblb5b6p2ncmlw7gd969kgwz49fl6a-perl5.28.0-Percona-Toolkit-3.0.12/bin
patching script interpreter paths in /nix/store/58jblb5b6p2ncmlw7gd969kgwz49fl6a-perl5.28.0-Percona-Toolkit-3.0.12
checking for references to /build in /nix/store/58jblb5b6p2ncmlw7gd969kgwz49fl6a-perl5.28.0-Percona-Toolkit-3.0.12...
```
