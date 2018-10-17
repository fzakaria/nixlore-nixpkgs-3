From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x11vnc: 0.9.13 -> 0.9.15, adding maintainer
Date: Wed, 17 Oct 2018 18:39:40 +0000
Message-ID: <48613.c430741929@nixpkgs.nixlore.dev>
In-Reply-To: <48613@nixpkgs.nixlore.dev>
References: <48613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48613#issuecomment-430741929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48613&attempt_id=04d30cb8-aa56-4ab9-b161-e77f0ae3ad43)

Attempted: x11vnc

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fs54pnl8wn7zvyajyg8j5y5rj7aj236h-x11vnc-0.9.15
shrinking /nix/store/fs54pnl8wn7zvyajyg8j5y5rj7aj236h-x11vnc-0.9.15/bin/x11vnc
gzipping man pages under /nix/store/fs54pnl8wn7zvyajyg8j5y5rj7aj236h-x11vnc-0.9.15/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fs54pnl8wn7zvyajyg8j5y5rj7aj236h-x11vnc-0.9.15/bin
patching script interpreter paths in /nix/store/fs54pnl8wn7zvyajyg8j5y5rj7aj236h-x11vnc-0.9.15
checking for references to /build in /nix/store/fs54pnl8wn7zvyajyg8j5y5rj7aj236h-x11vnc-0.9.15...
/nix/store/fs54pnl8wn7zvyajyg8j5y5rj7aj236h-x11vnc-0.9.15
```
