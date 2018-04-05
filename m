From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: 3.3.12 -> 3.3.13
Date: Thu, 05 Apr 2018 17:53:24 +0000
Message-ID: <38482.c379021973@nixpkgs.nixlore.dev>
In-Reply-To: <38482@nixpkgs.nixlore.dev>
References: <38482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38482#issuecomment-379021973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38482&attempt_id=cb9662f5-ed03-43d5-aa96-a75c3cf158ef)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/x2vscrbw4s5y1ahjsaplr1mnp73ywasd-procps-3.3.13/bin/pwdx
shrinking /nix/store/x2vscrbw4s5y1ahjsaplr1mnp73ywasd-procps-3.3.13/lib/libprocps.so.6.1.0
shrinking /nix/store/x2vscrbw4s5y1ahjsaplr1mnp73ywasd-procps-3.3.13/sbin/sysctl
gzipping man pages under /nix/store/x2vscrbw4s5y1ahjsaplr1mnp73ywasd-procps-3.3.13/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x2vscrbw4s5y1ahjsaplr1mnp73ywasd-procps-3.3.13/lib  /nix/store/x2vscrbw4s5y1ahjsaplr1mnp73ywasd-procps-3.3.13/bin  /nix/store/x2vscrbw4s5y1ahjsaplr1mnp73ywasd-procps-3.3.13/sbin
patching script interpreter paths in /nix/store/x2vscrbw4s5y1ahjsaplr1mnp73ywasd-procps-3.3.13
checking for references to /tmp/nix-build-procps-3.3.13.drv-0 in /nix/store/x2vscrbw4s5y1ahjsaplr1mnp73ywasd-procps-3.3.13...
moving /nix/store/x2vscrbw4s5y1ahjsaplr1mnp73ywasd-procps-3.3.13/sbin/* to /nix/store/x2vscrbw4s5y1ahjsaplr1mnp73ywasd-procps-3.3.13/bin
/nix/store/x2vscrbw4s5y1ahjsaplr1mnp73ywasd-procps-3.3.13
```
