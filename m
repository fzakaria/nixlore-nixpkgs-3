From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysvinit: 2.88dsf -> 2.89
Date: Thu, 29 Mar 2018 15:50:30 +0000
Message-ID: <38047.c377280643@nixpkgs.nixlore.dev>
In-Reply-To: <38047@nixpkgs.nixlore.dev>
References: <38047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38047#issuecomment-377280643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38047&attempt_id=54981c29-18c1-4c27-a902-09b46b7cf9a3)

Attempted: sysvinit

Partial log (click to expand)
```
shrinking /nix/store/n54idc6ddkgkwnbbg8y6avb5wvzb5s34-sysvinit-2.89/sbin/bootlogd
shrinking /nix/store/n54idc6ddkgkwnbbg8y6avb5wvzb5s34-sysvinit-2.89/sbin/runlevel
shrinking /nix/store/n54idc6ddkgkwnbbg8y6avb5wvzb5s34-sysvinit-2.89/sbin/init
gzipping man pages under /nix/store/n54idc6ddkgkwnbbg8y6avb5wvzb5s34-sysvinit-2.89/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n54idc6ddkgkwnbbg8y6avb5wvzb5s34-sysvinit-2.89/bin  /nix/store/n54idc6ddkgkwnbbg8y6avb5wvzb5s34-sysvinit-2.89/sbin
patching script interpreter paths in /nix/store/n54idc6ddkgkwnbbg8y6avb5wvzb5s34-sysvinit-2.89
checking for references to /build in /nix/store/n54idc6ddkgkwnbbg8y6avb5wvzb5s34-sysvinit-2.89...
moving /nix/store/n54idc6ddkgkwnbbg8y6avb5wvzb5s34-sysvinit-2.89/sbin/* to /nix/store/n54idc6ddkgkwnbbg8y6avb5wvzb5s34-sysvinit-2.89/bin
/nix/store/n54idc6ddkgkwnbbg8y6avb5wvzb5s34-sysvinit-2.89
```
