From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvheadend: 4.2.5 -> 4.2.6
Date: Wed, 28 Mar 2018 07:33:10 +0000
Message-ID: <37965.c376790114@nixpkgs.nixlore.dev>
In-Reply-To: <37965@nixpkgs.nixlore.dev>
References: <37965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37965#issuecomment-376790114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37965&attempt_id=338596bf-2e5f-4555-af1e-ecd41b34bd45)

Attempted: tvheadend

Partial log (click to expand)
```
find /nix/store/rgqxdqq7yyd5g4x4jb0mwayjpvvwma2c-tvheadend-4.2.6/share/tvheadend -name .git -exec rm -rf {} \; &>/dev/null || /bin/true
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rgqxdqq7yyd5g4x4jb0mwayjpvvwma2c-tvheadend-4.2.6
shrinking /nix/store/rgqxdqq7yyd5g4x4jb0mwayjpvvwma2c-tvheadend-4.2.6/bin/.tvheadend-wrapped
gzipping man pages under /nix/store/rgqxdqq7yyd5g4x4jb0mwayjpvvwma2c-tvheadend-4.2.6/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgqxdqq7yyd5g4x4jb0mwayjpvvwma2c-tvheadend-4.2.6/bin
patching script interpreter paths in /nix/store/rgqxdqq7yyd5g4x4jb0mwayjpvvwma2c-tvheadend-4.2.6
checking for references to /build in /nix/store/rgqxdqq7yyd5g4x4jb0mwayjpvvwma2c-tvheadend-4.2.6...
/nix/store/rgqxdqq7yyd5g4x4jb0mwayjpvvwma2c-tvheadend-4.2.6
```
