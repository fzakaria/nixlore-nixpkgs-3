From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.0.0 -> 1.1.0
Date: Fri, 27 Apr 2018 08:04:04 +0000
Message-ID: <39568.c384896879@nixpkgs.nixlore.dev>
In-Reply-To: <39568@nixpkgs.nixlore.dev>
References: <39568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39568#issuecomment-384896879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39568&attempt_id=5fe88a12-1c42-488c-b100-ff5e51b4eb25)

Attempted: pspg

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash PREFIX=/nix/store/cjwhc382wp6j6dx57nsz3frzzld44v7h-pspg-1.1.0 PKG_CONFIG=/nix/store/h343in4sc0596l9a3filqqizg9bgha5w-pkg-config-0.29.2/bin/pkg-config
tools/install.sh bin pspg "/nix/store/cjwhc382wp6j6dx57nsz3frzzld44v7h-pspg-1.1.0/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cjwhc382wp6j6dx57nsz3frzzld44v7h-pspg-1.1.0
shrinking /nix/store/cjwhc382wp6j6dx57nsz3frzzld44v7h-pspg-1.1.0/bin/pspg
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cjwhc382wp6j6dx57nsz3frzzld44v7h-pspg-1.1.0/bin
patching script interpreter paths in /nix/store/cjwhc382wp6j6dx57nsz3frzzld44v7h-pspg-1.1.0
checking for references to /build in /nix/store/cjwhc382wp6j6dx57nsz3frzzld44v7h-pspg-1.1.0...
/nix/store/cjwhc382wp6j6dx57nsz3frzzld44v7h-pspg-1.1.0
```
