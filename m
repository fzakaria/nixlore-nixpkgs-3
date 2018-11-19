From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2018.3 -> 2018.4
Date: Mon, 19 Nov 2018 15:46:02 +0000
Message-ID: <50734.c439938605@nixpkgs.nixlore.dev>
In-Reply-To: <50734@nixpkgs.nixlore.dev>
References: <50734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50734#issuecomment-439938605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50734&attempt_id=27cb5157-1783-4644-b3af-ce64bc0a40d1)

Attempted: gromacs

Partial log (click to expand)
```
-- Installing: /nix/store/17k3h91fsjm5g0xp8w7a6cqczcgp504v-gromacs-2018.4/include/gromacs/trajectoryanalysis/cmdlinerunner.h
-- Installing: /nix/store/17k3h91fsjm5g0xp8w7a6cqczcgp504v-gromacs-2018.4/bin/gmx
-- Up-to-date: /nix/store/17k3h91fsjm5g0xp8w7a6cqczcgp504v-gromacs-2018.4/bin
-- Installing: /nix/store/17k3h91fsjm5g0xp8w7a6cqczcgp504v-gromacs-2018.4/bin/gmx-completion.bash
-- Installing: /nix/store/17k3h91fsjm5g0xp8w7a6cqczcgp504v-gromacs-2018.4/bin/gmx-completion-gmx.bash
post-installation fixup
gzipping man pages under /nix/store/17k3h91fsjm5g0xp8w7a6cqczcgp504v-gromacs-2018.4/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/17k3h91fsjm5g0xp8w7a6cqczcgp504v-gromacs-2018.4/lib  /nix/store/17k3h91fsjm5g0xp8w7a6cqczcgp504v-gromacs-2018.4/bin
patching script interpreter paths in /nix/store/17k3h91fsjm5g0xp8w7a6cqczcgp504v-gromacs-2018.4
```
