From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetPackages.SharpFont: 3.1.0 -> 4.0.1
Date: Wed, 31 Oct 2018 19:40:50 +0000
Message-ID: <49545.c434821281@nixpkgs.nixlore.dev>
In-Reply-To: <49545@nixpkgs.nixlore.dev>
References: <49545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49545#issuecomment-434821281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49545&attempt_id=93f69523-aadf-4920-b7dd-71962acfb4ff)

Attempted: dotnetPackages.SharpFont, openra

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6m1hyj3pzlc36d25isdf86kjiyfi2mgx-openra-20180923
gzipping man pages under /nix/store/6m1hyj3pzlc36d25isdf86kjiyfi2mgx-openra-20180923/share/man/
patching script interpreter paths in /nix/store/6m1hyj3pzlc36d25isdf86kjiyfi2mgx-openra-20180923
/nix/store/6m1hyj3pzlc36d25isdf86kjiyfi2mgx-openra-20180923/lib/openra/.launch-game.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/6m1hyj3pzlc36d25isdf86kjiyfi2mgx-openra-20180923/lib/openra/launch-dedicated.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6m1hyj3pzlc36d25isdf86kjiyfi2mgx-openra-20180923...
/nix/store/idzplcsmi41qg79zl8ayhq96p03kwmkg-SharpFont-4.0.1
/nix/store/6m1hyj3pzlc36d25isdf86kjiyfi2mgx-openra-20180923
```
