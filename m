From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: allow sending mail when using opensmtpd
Date: Thu, 29 Mar 2018 19:32:41 +0000
Message-ID: <38067.c377347181@nixpkgs.nixlore.dev>
In-Reply-To: <38067@nixpkgs.nixlore.dev>
References: <38067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38067#issuecomment-377347181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38067&attempt_id=98bba9d6-338a-4397-9c58-98373ee8702c)

Attempted: mdadm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3g02fy269y31jkn3yr5r1v91k9ffia3m-mdadm-4.0
shrinking /nix/store/3g02fy269y31jkn3yr5r1v91k9ffia3m-mdadm-4.0/sbin/mdmon
shrinking /nix/store/3g02fy269y31jkn3yr5r1v91k9ffia3m-mdadm-4.0/sbin/mdadm
gzipping man pages under /nix/store/3g02fy269y31jkn3yr5r1v91k9ffia3m-mdadm-4.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3g02fy269y31jkn3yr5r1v91k9ffia3m-mdadm-4.0/lib  /nix/store/3g02fy269y31jkn3yr5r1v91k9ffia3m-mdadm-4.0/sbin
patching script interpreter paths in /nix/store/3g02fy269y31jkn3yr5r1v91k9ffia3m-mdadm-4.0
checking for references to /build in /nix/store/3g02fy269y31jkn3yr5r1v91k9ffia3m-mdadm-4.0...
moving /nix/store/3g02fy269y31jkn3yr5r1v91k9ffia3m-mdadm-4.0/sbin/* to /nix/store/3g02fy269y31jkn3yr5r1v91k9ffia3m-mdadm-4.0/bin
/nix/store/3g02fy269y31jkn3yr5r1v91k9ffia3m-mdadm-4.0
```
