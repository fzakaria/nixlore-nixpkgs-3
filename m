From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flink: 1.4.2 -> 1.5.0
Date: Wed, 11 Jul 2018 19:48:22 +0000
Message-ID: <43377.c404288847@nixpkgs.nixlore.dev>
In-Reply-To: <43377@nixpkgs.nixlore.dev>
References: <43377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43377#issuecomment-404288847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43377&attempt_id=c606fe83-6a8a-4f81-b4db-1e9a0837545a)

Attempted: flink, flink_1_3

Partial log (click to expand)
```
/nix/store/fb1rg0b9ac54ypgl6cmy8ngwy2gld41x-flink-1.5.0/opt/flink/bin/start-cluster.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/fb1rg0b9ac54ypgl6cmy8ngwy2gld41x-flink-1.5.0/opt/flink/bin/start-scala-shell.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/fb1rg0b9ac54ypgl6cmy8ngwy2gld41x-flink-1.5.0/opt/flink/bin/start-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/fb1rg0b9ac54ypgl6cmy8ngwy2gld41x-flink-1.5.0/opt/flink/bin/stop-cluster.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/fb1rg0b9ac54ypgl6cmy8ngwy2gld41x-flink-1.5.0/opt/flink/bin/stop-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/fb1rg0b9ac54ypgl6cmy8ngwy2gld41x-flink-1.5.0/opt/flink/bin/taskmanager.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/fb1rg0b9ac54ypgl6cmy8ngwy2gld41x-flink-1.5.0/opt/flink/bin/yarn-session.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/fb1rg0b9ac54ypgl6cmy8ngwy2gld41x-flink-1.5.0/opt/flink/bin/zookeeper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/fb1rg0b9ac54ypgl6cmy8ngwy2gld41x-flink-1.5.0
/nix/store/qb56hl0mydsz2dd83szx9zbkck46i39d-flink-1.3.3
```
