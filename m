From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2018 -> 2018.1
Date: Fri, 08 Jun 2018 14:11:24 +0000
Message-ID: <41689.c395773217@nixpkgs.nixlore.dev>
In-Reply-To: <41689@nixpkgs.nixlore.dev>
References: <41689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41689#issuecomment-395773217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41689&attempt_id=47ed7566-784b-433f-a535-cd9e000d8963)

Attempted: gromacs

Partial log (click to expand)
```
-- Installing: /nix/store/jgxj5msasaybhzdp6zkx6sizx0xiv29v-gromacs-2018.1/include/gromacs/trajectoryanalysis/cmdlinerunner.h
-- Installing: /nix/store/jgxj5msasaybhzdp6zkx6sizx0xiv29v-gromacs-2018.1/bin/gmx
-- Up-to-date: /nix/store/jgxj5msasaybhzdp6zkx6sizx0xiv29v-gromacs-2018.1/bin
-- Installing: /nix/store/jgxj5msasaybhzdp6zkx6sizx0xiv29v-gromacs-2018.1/bin/gmx-completion.bash
-- Installing: /nix/store/jgxj5msasaybhzdp6zkx6sizx0xiv29v-gromacs-2018.1/bin/gmx-completion-gmx.bash
post-installation fixup
gzipping man pages under /nix/store/jgxj5msasaybhzdp6zkx6sizx0xiv29v-gromacs-2018.1/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jgxj5msasaybhzdp6zkx6sizx0xiv29v-gromacs-2018.1/lib  /nix/store/jgxj5msasaybhzdp6zkx6sizx0xiv29v-gromacs-2018.1/bin
patching script interpreter paths in /nix/store/jgxj5msasaybhzdp6zkx6sizx0xiv29v-gromacs-2018.1
```
