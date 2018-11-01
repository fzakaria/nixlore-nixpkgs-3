From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] percona-toolkit: 3.0.11 -> 3.0.12
Date: Thu, 01 Nov 2018 17:20:26 +0000
Message-ID: <47963.c435116295@nixpkgs.nixlore.dev>
In-Reply-To: <47963@nixpkgs.nixlore.dev>
References: <47963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47963#issuecomment-435116295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47963&attempt_id=455a1ac2-f0ef-4ddf-8661-1d25adf99a48)

Attempted: perlPackages.PerconaToolkit

Partial log (click to expand)
```
Installing /nix/store/avm75h4rpb6mkj9qlrian67qp7s9c4cn-perl5.28.0-Percona-Toolkit-3.0.12/bin/pt-archiver
Installing /nix/store/avm75h4rpb6mkj9qlrian67qp7s9c4cn-perl5.28.0-Percona-Toolkit-3.0.12/bin/pt-align
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/avm75h4rpb6mkj9qlrian67qp7s9c4cn-perl5.28.0-Percona-Toolkit-3.0.12
gzipping man pages under /nix/store/avm75h4rpb6mkj9qlrian67qp7s9c4cn-perl5.28.0-Percona-Toolkit-3.0.12/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/avm75h4rpb6mkj9qlrian67qp7s9c4cn-perl5.28.0-Percona-Toolkit-3.0.12/lib  /nix/store/avm75h4rpb6mkj9qlrian67qp7s9c4cn-perl5.28.0-Percona-Toolkit-3.0.12/bin
patching script interpreter paths in /nix/store/avm75h4rpb6mkj9qlrian67qp7s9c4cn-perl5.28.0-Percona-Toolkit-3.0.12
checking for references to /build in /nix/store/avm75h4rpb6mkj9qlrian67qp7s9c4cn-perl5.28.0-Percona-Toolkit-3.0.12...
/nix/store/avm75h4rpb6mkj9qlrian67qp7s9c4cn-perl5.28.0-Percona-Toolkit-3.0.12
```
