From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-kafka: include Kafka Connect shell scripts
Date: Thu, 31 May 2018 20:00:17 +0000
Message-ID: <41322.c393661271@nixpkgs.nixlore.dev>
In-Reply-To: <41322@nixpkgs.nixlore.dev>
References: <41322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41322#issuecomment-393661271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41322&attempt_id=05ad4df6-d007-4313-9d25-bfdbffedfa96)

Attempted: apacheKafka_1_1

Partial log (click to expand)
```
/nix/store/vafa2lxmmr25901hvf9zwi3k4m3l068q-apache-kafka-2.12-1.1.0/bin/.kafka-delegation-tokens.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/vafa2lxmmr25901hvf9zwi3k4m3l068q-apache-kafka-2.12-1.1.0/bin/.kafka-consumer-groups.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/vafa2lxmmr25901hvf9zwi3k4m3l068q-apache-kafka-2.12-1.1.0/bin/.kafka-server-stop.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/vafa2lxmmr25901hvf9zwi3k4m3l068q-apache-kafka-2.12-1.1.0/bin/.kafka-mirror-maker.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/vafa2lxmmr25901hvf9zwi3k4m3l068q-apache-kafka-2.12-1.1.0/bin/.kafka-console-producer.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/vafa2lxmmr25901hvf9zwi3k4m3l068q-apache-kafka-2.12-1.1.0/bin/.kafka-verifiable-consumer.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/vafa2lxmmr25901hvf9zwi3k4m3l068q-apache-kafka-2.12-1.1.0/bin/.kafka-delete-records.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/vafa2lxmmr25901hvf9zwi3k4m3l068q-apache-kafka-2.12-1.1.0/bin/.kafka-consumer-perf-test.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/vafa2lxmmr25901hvf9zwi3k4m3l068q-apache-kafka-2.12-1.1.0...
/nix/store/vafa2lxmmr25901hvf9zwi3k4m3l068q-apache-kafka-2.12-1.1.0
```
