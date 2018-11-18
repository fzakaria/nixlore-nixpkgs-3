From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: 4.6.3 -> 4.6.4
Date: Sun, 18 Nov 2018 09:33:57 +0000
Message-ID: <50568.c439679434@nixpkgs.nixlore.dev>
In-Reply-To: <50568@nixpkgs.nixlore.dev>
References: <50568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50568#issuecomment-439679434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50568&attempt_id=3db89fac-adc0-4976-a476-07a621b75219)

Attempted: sleuthkit

Partial log (click to expand)
```
gzipping man pages under /nix/store/2lp7mzgnrbwygi4zlidxgr8mczxxfmhk-sleuthkit-4.6.4/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2lp7mzgnrbwygi4zlidxgr8mczxxfmhk-sleuthkit-4.6.4/lib  /nix/store/2lp7mzgnrbwygi4zlidxgr8mczxxfmhk-sleuthkit-4.6.4/bin
patching script interpreter paths in /nix/store/2lp7mzgnrbwygi4zlidxgr8mczxxfmhk-sleuthkit-4.6.4
basename: invalid option -- 'w'
Try 'basename --help' for more information.
basename: invalid option -- 'w'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/2lp7mzgnrbwygi4zlidxgr8mczxxfmhk-sleuthkit-4.6.4...
/nix/store/2lp7mzgnrbwygi4zlidxgr8mczxxfmhk-sleuthkit-4.6.4
```
