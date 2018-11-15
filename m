From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.HashDiff: init at 0.010
Date: Thu, 15 Nov 2018 11:29:23 +0000
Message-ID: <50243.c439009279@nixpkgs.nixlore.dev>
In-Reply-To: <50243@nixpkgs.nixlore.dev>
References: <50243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50243#issuecomment-439009279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50243&attempt_id=881cdaff-88f7-433e-872a-b0bfef185520)

Attempted: perlPackages.HashDiff

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1whf5syfz6s0rpm6zhfqn4wn6dlszl65-perl5.28.0-Hash-Diff-0.010/lib
patching script interpreter paths in /nix/store/1whf5syfz6s0rpm6zhfqn4wn6dlszl65-perl5.28.0-Hash-Diff-0.010
checking for references to /build in /nix/store/1whf5syfz6s0rpm6zhfqn4wn6dlszl65-perl5.28.0-Hash-Diff-0.010...
shrinking RPATHs of ELF executables and libraries in /nix/store/36cfy48p6agxcshz6v6700q3lflc9z6h-perl5.28.0-Hash-Diff-0.010-devdoc
gzipping man pages under /nix/store/36cfy48p6agxcshz6v6700q3lflc9z6h-perl5.28.0-Hash-Diff-0.010-devdoc/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/36cfy48p6agxcshz6v6700q3lflc9z6h-perl5.28.0-Hash-Diff-0.010-devdoc
checking for references to /build in /nix/store/36cfy48p6agxcshz6v6700q3lflc9z6h-perl5.28.0-Hash-Diff-0.010-devdoc...
/nix/store/1whf5syfz6s0rpm6zhfqn4wn6dlszl65-perl5.28.0-Hash-Diff-0.010
```
