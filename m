From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aircrack-ng: 1.2 -> 1.4
Date: Thu, 25 Oct 2018 16:57:02 +0000
Message-ID: <49098.c433127740@nixpkgs.nixlore.dev>
In-Reply-To: <49098@nixpkgs.nixlore.dev>
References: <49098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49098#issuecomment-433127740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49098&attempt_id=1310b958-c6ba-4162-b81c-7ede499ba12b)

Attempted: aircrack-ng

Partial log (click to expand)
```
shrinking /nix/store/zz74xnazjvqc99k4kz617swjdp459q1g-aircrack-ng-1.4/sbin/airbase-ng
gzipping man pages under /nix/store/zz74xnazjvqc99k4kz617swjdp459q1g-aircrack-ng-1.4/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zz74xnazjvqc99k4kz617swjdp459q1g-aircrack-ng-1.4/lib  /nix/store/zz74xnazjvqc99k4kz617swjdp459q1g-aircrack-ng-1.4/bin  /nix/store/zz74xnazjvqc99k4kz617swjdp459q1g-aircrack-ng-1.4/sbin
patching script interpreter paths in /nix/store/zz74xnazjvqc99k4kz617swjdp459q1g-aircrack-ng-1.4
/nix/store/zz74xnazjvqc99k4kz617swjdp459q1g-aircrack-ng-1.4/sbin/airmon-ng: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/zz74xnazjvqc99k4kz617swjdp459q1g-aircrack-ng-1.4/sbin/airodump-ng-oui-update: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zz74xnazjvqc99k4kz617swjdp459q1g-aircrack-ng-1.4...
moving /nix/store/zz74xnazjvqc99k4kz617swjdp459q1g-aircrack-ng-1.4/sbin/* to /nix/store/zz74xnazjvqc99k4kz617swjdp459q1g-aircrack-ng-1.4/bin
/nix/store/zz74xnazjvqc99k4kz617swjdp459q1g-aircrack-ng-1.4
```
