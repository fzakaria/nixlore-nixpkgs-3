From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: bump copybuf, disable utmp/wtmp when not supported (musl)
Date: Sat, 10 Feb 2018 13:33:25 +0000
Message-ID: <34207.c364654385@nixpkgs.nixlore.dev>
In-Reply-To: <34207@nixpkgs.nixlore.dev>
References: <34207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34207#issuecomment-364654385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34207&attempt_id=fdc583ab-d432-40ea-a049-4c288be63999)

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pmyl82gqggp1d63x9nxjds7117p27v62-busybox-1.28.0
shrinking /nix/store/pmyl82gqggp1d63x9nxjds7117p27v62-busybox-1.28.0/bin/busybox
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pmyl82gqggp1d63x9nxjds7117p27v62-busybox-1.28.0/bin  /nix/store/pmyl82gqggp1d63x9nxjds7117p27v62-busybox-1.28.0/sbin 
patching script interpreter paths in /nix/store/pmyl82gqggp1d63x9nxjds7117p27v62-busybox-1.28.0
checking for references to /tmp/nix-build-busybox-1.28.0.drv-0 in /nix/store/pmyl82gqggp1d63x9nxjds7117p27v62-busybox-1.28.0...
moving /nix/store/pmyl82gqggp1d63x9nxjds7117p27v62-busybox-1.28.0/sbin/* to /nix/store/pmyl82gqggp1d63x9nxjds7117p27v62-busybox-1.28.0/bin
/nix/store/pmyl82gqggp1d63x9nxjds7117p27v62-busybox-1.28.0
```
