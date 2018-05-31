From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-kafka: include Kafka Connect shell scripts
Date: Thu, 31 May 2018 19:47:57 +0000
Message-ID: <41322.c393657036@nixpkgs.nixlore.dev>
In-Reply-To: <41322@nixpkgs.nixlore.dev>
References: <41322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41322#issuecomment-393657036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41322&attempt_id=1274afa2-6285-448e-b3d7-8bf7f15a00a0)

Attempted: apacheKafka_1_1

Partial log (click to expand)
```
/nix/store/igjkb7pw291r0c8ywa0jk85inykgns8g-apache-kafka-2.12-1.1.0/bin/.kafka-replica-verification.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/igjkb7pw291r0c8ywa0jk85inykgns8g-apache-kafka-2.12-1.1.0/bin/.kafka-run-class.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/igjkb7pw291r0c8ywa0jk85inykgns8g-apache-kafka-2.12-1.1.0/bin/.kafka-server-start.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/igjkb7pw291r0c8ywa0jk85inykgns8g-apache-kafka-2.12-1.1.0/bin/.kafka-server-stop.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/igjkb7pw291r0c8ywa0jk85inykgns8g-apache-kafka-2.12-1.1.0/bin/.kafka-simple-consumer-shell.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/igjkb7pw291r0c8ywa0jk85inykgns8g-apache-kafka-2.12-1.1.0/bin/.kafka-streams-application-reset.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/igjkb7pw291r0c8ywa0jk85inykgns8g-apache-kafka-2.12-1.1.0/bin/.kafka-topics.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/igjkb7pw291r0c8ywa0jk85inykgns8g-apache-kafka-2.12-1.1.0/bin/.kafka-verifiable-consumer.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/igjkb7pw291r0c8ywa0jk85inykgns8g-apache-kafka-2.12-1.1.0/bin/.kafka-verifiable-producer.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/igjkb7pw291r0c8ywa0jk85inykgns8g-apache-kafka-2.12-1.1.0
```
