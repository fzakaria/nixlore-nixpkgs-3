From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2018 -> 2018.1
Date: Fri, 08 Jun 2018 14:10:27 +0000
Message-ID: <41689.c395772885@nixpkgs.nixlore.dev>
In-Reply-To: <41689@nixpkgs.nixlore.dev>
References: <41689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41689#issuecomment-395772885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41689&attempt_id=f335abe9-64a7-4103-88f7-4a4fd7dd20dd)

Attempted: gromacs

Partial log (click to expand)
```
-- Installing: /nix/store/0ssbq8lif7a19mxksh63w1psr1pai4ab-gromacs-2018.1/bin/gmx-completion-gmx.bash
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0ssbq8lif7a19mxksh63w1psr1pai4ab-gromacs-2018.1
shrinking /nix/store/0ssbq8lif7a19mxksh63w1psr1pai4ab-gromacs-2018.1/bin/gmx
shrinking /nix/store/0ssbq8lif7a19mxksh63w1psr1pai4ab-gromacs-2018.1/lib/libgromacs.so.3.1.0
gzipping man pages under /nix/store/0ssbq8lif7a19mxksh63w1psr1pai4ab-gromacs-2018.1/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ssbq8lif7a19mxksh63w1psr1pai4ab-gromacs-2018.1/lib  /nix/store/0ssbq8lif7a19mxksh63w1psr1pai4ab-gromacs-2018.1/bin
patching script interpreter paths in /nix/store/0ssbq8lif7a19mxksh63w1psr1pai4ab-gromacs-2018.1
checking for references to /build in /nix/store/0ssbq8lif7a19mxksh63w1psr1pai4ab-gromacs-2018.1...
```
