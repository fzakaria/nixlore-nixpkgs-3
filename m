From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2018.2 -> 2018.3
Date: Fri, 07 Sep 2018 04:09:07 +0000
Message-ID: <46275.c419316700@nixpkgs.nixlore.dev>
In-Reply-To: <46275@nixpkgs.nixlore.dev>
References: <46275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46275#issuecomment-419316700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46275&attempt_id=10b7ba25-8a96-4cd3-956d-8d3f3de66389)

Attempted: gromacs

Partial log (click to expand)
```
-- Installing: /nix/store/kadxszdgrahx1x8z7yv2lyym2nxxfd2b-gromacs-2018.3/bin/gmx-completion-gmx.bash
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kadxszdgrahx1x8z7yv2lyym2nxxfd2b-gromacs-2018.3
shrinking /nix/store/kadxszdgrahx1x8z7yv2lyym2nxxfd2b-gromacs-2018.3/lib/libgromacs.so.3.3.0
shrinking /nix/store/kadxszdgrahx1x8z7yv2lyym2nxxfd2b-gromacs-2018.3/bin/gmx
gzipping man pages under /nix/store/kadxszdgrahx1x8z7yv2lyym2nxxfd2b-gromacs-2018.3/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kadxszdgrahx1x8z7yv2lyym2nxxfd2b-gromacs-2018.3/lib  /nix/store/kadxszdgrahx1x8z7yv2lyym2nxxfd2b-gromacs-2018.3/bin
patching script interpreter paths in /nix/store/kadxszdgrahx1x8z7yv2lyym2nxxfd2b-gromacs-2018.3
checking for references to /build in /nix/store/kadxszdgrahx1x8z7yv2lyym2nxxfd2b-gromacs-2018.3...
```
