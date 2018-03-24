From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glyr: enable darwin build
Date: Sat, 24 Mar 2018 19:11:24 +0000
Message-ID: <37738.c375917420@nixpkgs.nixlore.dev>
In-Reply-To: <37738@nixpkgs.nixlore.dev>
References: <37738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37738#issuecomment-375917420
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37738&attempt_id=dcc2afd1-0e6b-4d43-841e-cc39112c9cfd)

Attempted: glyr

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/clmfy2q6ml598c1f77jh9p579zviq1w6-glyr-1.0.10
shrinking /nix/store/clmfy2q6ml598c1f77jh9p579zviq1w6-glyr-1.0.10/bin/glyrc
shrinking /nix/store/clmfy2q6ml598c1f77jh9p579zviq1w6-glyr-1.0.10/lib/libglyr.so.1.1.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/clmfy2q6ml598c1f77jh9p579zviq1w6-glyr-1.0.10/lib  /nix/store/clmfy2q6ml598c1f77jh9p579zviq1w6-glyr-1.0.10/bin
patching script interpreter paths in /nix/store/clmfy2q6ml598c1f77jh9p579zviq1w6-glyr-1.0.10
checking for references to /tmp/nix-build-glyr-1.0.10.drv-0 in /nix/store/clmfy2q6ml598c1f77jh9p579zviq1w6-glyr-1.0.10...
/nix/store/clmfy2q6ml598c1f77jh9p579zviq1w6-glyr-1.0.10
```
