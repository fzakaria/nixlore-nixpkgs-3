From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2018.2 -> 2018.3
Date: Fri, 07 Sep 2018 04:14:25 +0000
Message-ID: <46275.c419317318@nixpkgs.nixlore.dev>
In-Reply-To: <46275@nixpkgs.nixlore.dev>
References: <46275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46275#issuecomment-419317318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46275&attempt_id=b7d82de9-4114-4807-a390-fc518a09fad7)

Attempted: gromacs

Partial log (click to expand)
```
-- Installing: /nix/store/p528mqlfb4q5wxg6ga2d27v1iyrnlaqf-gromacs-2018.3/include/gromacs/trajectoryanalysis/cmdlinerunner.h
-- Installing: /nix/store/p528mqlfb4q5wxg6ga2d27v1iyrnlaqf-gromacs-2018.3/bin/gmx
-- Up-to-date: /nix/store/p528mqlfb4q5wxg6ga2d27v1iyrnlaqf-gromacs-2018.3/bin
-- Installing: /nix/store/p528mqlfb4q5wxg6ga2d27v1iyrnlaqf-gromacs-2018.3/bin/gmx-completion.bash
-- Installing: /nix/store/p528mqlfb4q5wxg6ga2d27v1iyrnlaqf-gromacs-2018.3/bin/gmx-completion-gmx.bash
post-installation fixup
gzipping man pages under /nix/store/p528mqlfb4q5wxg6ga2d27v1iyrnlaqf-gromacs-2018.3/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p528mqlfb4q5wxg6ga2d27v1iyrnlaqf-gromacs-2018.3/lib  /nix/store/p528mqlfb4q5wxg6ga2d27v1iyrnlaqf-gromacs-2018.3/bin
patching script interpreter paths in /nix/store/p528mqlfb4q5wxg6ga2d27v1iyrnlaqf-gromacs-2018.3
```
