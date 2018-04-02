From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 3.8 -> 3.8.1
Date: Mon, 02 Apr 2018 19:25:49 +0000
Message-ID: <38350.c378018061@nixpkgs.nixlore.dev>
In-Reply-To: <38350@nixpkgs.nixlore.dev>
References: <38350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38350#issuecomment-378018061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38350&attempt_id=4c898197-3d85-49c6-9420-4b74c5a81818)

Attempted: criu

Partial log (click to expand)
```
shrinking /nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1/bin/compel
shrinking /nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1/sbin/criu
gzipping man pages under /nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1/lib  /nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1/libexec  /nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1/bin  /nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1/sbin
patching script interpreter paths in /nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1
/nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1/libexec/criu/scripts/systemd-autofs-restart.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1...
/nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1
moving /nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1/sbin/* to /nix/store/yqfshz1c0qp2h8vdcswiaknxb6ibxfsl-criu-3.8.1/bin
```
