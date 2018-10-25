From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [18.03] Security backport for fuse (CVE-2018-10906)
Date: Thu, 25 Oct 2018 20:03:26 +0000
Message-ID: <48757.c433186554@nixpkgs.nixlore.dev>
In-Reply-To: <48757@nixpkgs.nixlore.dev>
References: <48757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48757#issuecomment-433186554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48757&attempt_id=13008ed0-7425-48cf-81bc-4bfe2a0bbd00)

Attempted: fuse, fuse3

Partial log (click to expand)
```
shrinking /nix/store/gplmjp4drkz6yh28gfhln1g7fa1k0shg-fuse-2.9.8/lib/libulockmgr.so.1.0.1
shrinking /nix/store/gplmjp4drkz6yh28gfhln1g7fa1k0shg-fuse-2.9.8/lib/libfuse.so.2.9.8
gzipping man pages under /nix/store/gplmjp4drkz6yh28gfhln1g7fa1k0shg-fuse-2.9.8/share/man/
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gplmjp4drkz6yh28gfhln1g7fa1k0shg-fuse-2.9.8/lib  /nix/store/gplmjp4drkz6yh28gfhln1g7fa1k0shg-fuse-2.9.8/bin  /nix/store/gplmjp4drkz6yh28gfhln1g7fa1k0shg-fuse-2.9.8/sbin
patching script interpreter paths in /nix/store/gplmjp4drkz6yh28gfhln1g7fa1k0shg-fuse-2.9.8
checking for references to /build in /nix/store/gplmjp4drkz6yh28gfhln1g7fa1k0shg-fuse-2.9.8...
moving /nix/store/gplmjp4drkz6yh28gfhln1g7fa1k0shg-fuse-2.9.8/sbin/* to /nix/store/gplmjp4drkz6yh28gfhln1g7fa1k0shg-fuse-2.9.8/bin
/nix/store/gplmjp4drkz6yh28gfhln1g7fa1k0shg-fuse-2.9.8
/nix/store/2r9nr1w7hzfsg4gqn6qnq2q6zqpwbcy9-fuse-3.2.5
```
