From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flink: 1.3.2 -> 1.4.0
Date: Tue, 20 Feb 2018 19:08:42 +0000
Message-ID: <33143.c367084717@nixpkgs.nixlore.dev>
In-Reply-To: <33143@nixpkgs.nixlore.dev>
References: <33143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33143#issuecomment-367084717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33143&attempt_id=6d4d0de6-6f66-4a3b-b748-108c2647ab13)

Partial log (click to expand)
```
/nix/store/dr5aarhs7j8pi0zb05j7m3sj6fjczpds-flink-1.4.0/opt/flink/bin/start-local.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/dr5aarhs7j8pi0zb05j7m3sj6fjczpds-flink-1.4.0/opt/flink/bin/stop-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/dr5aarhs7j8pi0zb05j7m3sj6fjczpds-flink-1.4.0/opt/flink/bin/pyflink.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/dr5aarhs7j8pi0zb05j7m3sj6fjczpds-flink-1.4.0/opt/flink/bin/historyserver.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/dr5aarhs7j8pi0zb05j7m3sj6fjczpds-flink-1.4.0/opt/flink/bin/mesos-appmaster.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/dr5aarhs7j8pi0zb05j7m3sj6fjczpds-flink-1.4.0/opt/flink/bin/stop-cluster.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/dr5aarhs7j8pi0zb05j7m3sj6fjczpds-flink-1.4.0/opt/flink/bin/flink: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/dr5aarhs7j8pi0zb05j7m3sj6fjczpds-flink-1.4.0/opt/flink/bin/start-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-flink-1.4.0.drv-0 in /nix/store/dr5aarhs7j8pi0zb05j7m3sj6fjczpds-flink-1.4.0...
/nix/store/dr5aarhs7j8pi0zb05j7m3sj6fjczpds-flink-1.4.0
```
