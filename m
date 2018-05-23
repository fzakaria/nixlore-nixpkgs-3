From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: gfortran -> nativeBuildInputs (fix #40976)
Date: Wed, 23 May 2018 12:12:31 +0000
Message-ID: <40984.c391324221@nixpkgs.nixlore.dev>
In-Reply-To: <40984@nixpkgs.nixlore.dev>
References: <40984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40984#issuecomment-391324221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40984&attempt_id=5c62f1c3-3a04-43fb-a936-0c9687e7d540)

Attempted: gmsh

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '-F/nix/store/55qbcpgpnl8b0skn4lbcmdz9s751bl65-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/zl3vsrqfwx4xvxagdrdqav73yl53cxps-libc++-5.0.1/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/55qbcpgpnl8b0skn4lbcmdz9s751bl65-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/zl3vsrqfwx4xvxagdrdqav73yl53cxps-libc++-5.0.1/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/55qbcpgpnl8b0skn4lbcmdz9s751bl65-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-D _FORTIFY_SOURCE=2' [-Wunused-command-line-argument]
building of '/nix/store/brqsigg1wajxw7gvzb927nsa4prd2c1c-atlas-3.10.3.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/8i91bxmpg4samnj0q0drfbz3d4azkks6-liblapack-3.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h0msnvzrvjc1677ihx2ac82qhjrxc9ly-gmsh-3.0.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/h0msnvzrvjc1677ihx2ac82qhjrxc9ly-gmsh-3.0.6.drv' failed
```
