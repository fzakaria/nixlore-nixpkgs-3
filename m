From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlas: 3.10.2 -> 3.10.3
Date: Tue, 01 May 2018 06:56:20 +0000
Message-ID: <39795.c385611951@nixpkgs.nixlore.dev>
In-Reply-To: <39795@nixpkgs.nixlore.dev>
References: <39795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39795#issuecomment-385611951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39795&attempt_id=5efeb0e1-8339-4c04-a389-63c740e1a22c)

Attempted: atlas

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '-idirafter /nix/store/ip8885s312kimdzlrm1f3ngl0jwdybdq-gfortran-7.3.0/lib/gcc/x86_64-apple-darwin/7.3.0/include-fixed' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/zl3vsrqfwx4xvxagdrdqav73yl53cxps-libc++-5.0.1/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/55qbcpgpnl8b0skn4lbcmdz9s751bl65-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/zl3vsrqfwx4xvxagdrdqav73yl53cxps-libc++-5.0.1/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/55qbcpgpnl8b0skn4lbcmdz9s751bl65-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-isystem /nix/store/zl3vsrqfwx4xvxagdrdqav73yl53cxps-libc++-5.0.1/include' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-F/nix/store/55qbcpgpnl8b0skn4lbcmdz9s751bl65-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-D _FORTIFY_SOURCE=2' [-Wunused-command-line-argument]
building of '/nix/store/wz7i8ikm6wca7cd76inmvqgcl2m6grfx-atlas-3.10.3.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/wz7i8ikm6wca7cd76inmvqgcl2m6grfx-atlas-3.10.3.drv' failed
```
