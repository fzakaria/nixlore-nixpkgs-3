From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 2018.2 -> 2018.3
Date: Fri, 07 Sep 2018 04:16:44 +0000
Message-ID: <46275.c419317608@nixpkgs.nixlore.dev>
In-Reply-To: <46275@nixpkgs.nixlore.dev>
References: <46275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46275#issuecomment-419317608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46275&attempt_id=976e444c-0947-4aa5-b44b-f9404ae5d574)

Attempted: gromacs

Partial log (click to expand)
```
-- Installing: /nix/store/csr319fk2dz6m21yixjka2q3h3mr80s7-gromacs-2018.3/bin/gmx-completion-gmx.bash
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/csr319fk2dz6m21yixjka2q3h3mr80s7-gromacs-2018.3
shrinking /nix/store/csr319fk2dz6m21yixjka2q3h3mr80s7-gromacs-2018.3/lib/libgromacs.so.3.3.0
shrinking /nix/store/csr319fk2dz6m21yixjka2q3h3mr80s7-gromacs-2018.3/bin/gmx
gzipping man pages under /nix/store/csr319fk2dz6m21yixjka2q3h3mr80s7-gromacs-2018.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/csr319fk2dz6m21yixjka2q3h3mr80s7-gromacs-2018.3/lib  /nix/store/csr319fk2dz6m21yixjka2q3h3mr80s7-gromacs-2018.3/bin
patching script interpreter paths in /nix/store/csr319fk2dz6m21yixjka2q3h3mr80s7-gromacs-2018.3
checking for references to /build in /nix/store/csr319fk2dz6m21yixjka2q3h3mr80s7-gromacs-2018.3...
```
