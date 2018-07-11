From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flink: 1.4.2 -> 1.5.0
Date: Wed, 11 Jul 2018 19:41:58 +0000
Message-ID: <43377.c404287273@nixpkgs.nixlore.dev>
In-Reply-To: <43377@nixpkgs.nixlore.dev>
References: <43377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43377#issuecomment-404287273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43377&attempt_id=d940859f-0517-4bf7-b059-baab245097e3)

Attempted: flink, flink_1_3

Partial log (click to expand)
```
/nix/store/iy32l030p4qx149qr49ryl34blgnm761-flink-1.5.0/opt/flink/bin/start-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/iy32l030p4qx149qr49ryl34blgnm761-flink-1.5.0/opt/flink/bin/yarn-session.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/iy32l030p4qx149qr49ryl34blgnm761-flink-1.5.0/opt/flink/bin/flink-daemon.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/iy32l030p4qx149qr49ryl34blgnm761-flink-1.5.0/opt/flink/bin/pyflink-stream.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/iy32l030p4qx149qr49ryl34blgnm761-flink-1.5.0/opt/flink/bin/mesos-appmaster.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/iy32l030p4qx149qr49ryl34blgnm761-flink-1.5.0/opt/flink/bin/flink: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/iy32l030p4qx149qr49ryl34blgnm761-flink-1.5.0/opt/flink/bin/flink-console.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/iy32l030p4qx149qr49ryl34blgnm761-flink-1.5.0...
/nix/store/iy32l030p4qx149qr49ryl34blgnm761-flink-1.5.0
/nix/store/byr3vhini7axrlw6z8r3i10p9hp3r71z-flink-1.3.3
```
