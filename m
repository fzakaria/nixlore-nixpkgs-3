From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2018.1 -> 2018.2
Date: Sun, 24 Jun 2018 08:11:36 +0000
Message-ID: <42504.c399738266@nixpkgs.nixlore.dev>
In-Reply-To: <42504@nixpkgs.nixlore.dev>
References: <42504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42504#issuecomment-399738266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42504&attempt_id=64ec53ef-8877-479e-a448-a4e3303b42a3)

Attempted: gromacs

Partial log (click to expand)
```
-- Installing: /nix/store/m5x025lpwhwq7dcbwms65fn3gfwmnhkl-gromacs-2018.2/include/gromacs/trajectoryanalysis/cmdlinerunner.h
-- Installing: /nix/store/m5x025lpwhwq7dcbwms65fn3gfwmnhkl-gromacs-2018.2/bin/gmx
-- Up-to-date: /nix/store/m5x025lpwhwq7dcbwms65fn3gfwmnhkl-gromacs-2018.2/bin
-- Installing: /nix/store/m5x025lpwhwq7dcbwms65fn3gfwmnhkl-gromacs-2018.2/bin/gmx-completion.bash
-- Installing: /nix/store/m5x025lpwhwq7dcbwms65fn3gfwmnhkl-gromacs-2018.2/bin/gmx-completion-gmx.bash
post-installation fixup
gzipping man pages under /nix/store/m5x025lpwhwq7dcbwms65fn3gfwmnhkl-gromacs-2018.2/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m5x025lpwhwq7dcbwms65fn3gfwmnhkl-gromacs-2018.2/lib  /nix/store/m5x025lpwhwq7dcbwms65fn3gfwmnhkl-gromacs-2018.2/bin
patching script interpreter paths in /nix/store/m5x025lpwhwq7dcbwms65fn3gfwmnhkl-gromacs-2018.2
```
