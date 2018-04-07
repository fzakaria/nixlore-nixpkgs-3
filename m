From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.15.0 -> 4.16.0
Date: Sat, 07 Apr 2018 16:30:23 +0000
Message-ID: <38556.c379481965@nixpkgs.nixlore.dev>
In-Reply-To: <38556@nixpkgs.nixlore.dev>
References: <38556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38556#issuecomment-379481965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38556&attempt_id=789cbb63-75b8-44d1-a4fe-cabfa881bbd6)

Attempted: iproute

Partial log (click to expand)
```
shrinking /nix/store/h800kpi9dkfja5j9hkp0bfzlwwsk8vii-iproute2-4.16.0/sbin/tc
shrinking /nix/store/h800kpi9dkfja5j9hkp0bfzlwwsk8vii-iproute2-4.16.0/sbin/rtmon
shrinking /nix/store/h800kpi9dkfja5j9hkp0bfzlwwsk8vii-iproute2-4.16.0/sbin/ip
gzipping man pages under /nix/store/h800kpi9dkfja5j9hkp0bfzlwwsk8vii-iproute2-4.16.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h800kpi9dkfja5j9hkp0bfzlwwsk8vii-iproute2-4.16.0/lib  /nix/store/h800kpi9dkfja5j9hkp0bfzlwwsk8vii-iproute2-4.16.0/sbin
patching script interpreter paths in /nix/store/h800kpi9dkfja5j9hkp0bfzlwwsk8vii-iproute2-4.16.0
checking for references to /build in /nix/store/h800kpi9dkfja5j9hkp0bfzlwwsk8vii-iproute2-4.16.0...
moving /nix/store/h800kpi9dkfja5j9hkp0bfzlwwsk8vii-iproute2-4.16.0/sbin/* to /nix/store/h800kpi9dkfja5j9hkp0bfzlwwsk8vii-iproute2-4.16.0/bin
/nix/store/h800kpi9dkfja5j9hkp0bfzlwwsk8vii-iproute2-4.16.0
```
