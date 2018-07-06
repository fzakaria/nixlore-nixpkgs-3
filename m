From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-kafka: add missing gnugrep gnused and cureutils deps
Date: Fri, 06 Jul 2018 12:06:05 +0000
Message-ID: <43111.c403014663@nixpkgs.nixlore.dev>
In-Reply-To: <43111@nixpkgs.nixlore.dev>
References: <43111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43111#issuecomment-403014663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43111&attempt_id=b3a88267-790e-475a-84f8-caa8acec1a01)

Attempted: apacheKafka

Partial log (click to expand)
```
/nix/store/x5xvn739kmbq49vy468lky2sqni7fp5z-apache-kafka-2.12-1.1.0/bin/.kafka-replica-verification.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/x5xvn739kmbq49vy468lky2sqni7fp5z-apache-kafka-2.12-1.1.0/bin/.kafka-run-class.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/x5xvn739kmbq49vy468lky2sqni7fp5z-apache-kafka-2.12-1.1.0/bin/.kafka-server-start.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/x5xvn739kmbq49vy468lky2sqni7fp5z-apache-kafka-2.12-1.1.0/bin/.kafka-server-stop.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/x5xvn739kmbq49vy468lky2sqni7fp5z-apache-kafka-2.12-1.1.0/bin/.kafka-simple-consumer-shell.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/x5xvn739kmbq49vy468lky2sqni7fp5z-apache-kafka-2.12-1.1.0/bin/.kafka-streams-application-reset.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/x5xvn739kmbq49vy468lky2sqni7fp5z-apache-kafka-2.12-1.1.0/bin/.kafka-topics.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/x5xvn739kmbq49vy468lky2sqni7fp5z-apache-kafka-2.12-1.1.0/bin/.kafka-verifiable-consumer.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/x5xvn739kmbq49vy468lky2sqni7fp5z-apache-kafka-2.12-1.1.0/bin/.kafka-verifiable-producer.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/x5xvn739kmbq49vy468lky2sqni7fp5z-apache-kafka-2.12-1.1.0
```
