From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 4.6.7 -> 2018
Date: Thu, 08 Mar 2018 23:40:29 +0000
Message-ID: <36582.c371663402@nixpkgs.nixlore.dev>
In-Reply-To: <36582@nixpkgs.nixlore.dev>
References: <36582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36582#issuecomment-371663402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36582&attempt_id=87d0e227-1cf8-47d6-a64b-e21ffdfb8a2c)

Partial log (click to expand)
```
-- Installing: /nix/store/70bjknx7si5wdx2sfg4iammlzlb1vgbh-gromacs-2018/include/gromacs/trajectoryanalysis/cmdlinerunner.h
-- Installing: /nix/store/70bjknx7si5wdx2sfg4iammlzlb1vgbh-gromacs-2018/bin/gmx
-- Up-to-date: /nix/store/70bjknx7si5wdx2sfg4iammlzlb1vgbh-gromacs-2018/bin
-- Installing: /nix/store/70bjknx7si5wdx2sfg4iammlzlb1vgbh-gromacs-2018/bin/gmx-completion.bash
-- Installing: /nix/store/70bjknx7si5wdx2sfg4iammlzlb1vgbh-gromacs-2018/bin/gmx-completion-gmx.bash
post-installation fixup
gzipping man pages under /nix/store/70bjknx7si5wdx2sfg4iammlzlb1vgbh-gromacs-2018/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/70bjknx7si5wdx2sfg4iammlzlb1vgbh-gromacs-2018/lib  /nix/store/70bjknx7si5wdx2sfg4iammlzlb1vgbh-gromacs-2018/bin
patching script interpreter paths in /nix/store/70bjknx7si5wdx2sfg4iammlzlb1vgbh-gromacs-2018
```
