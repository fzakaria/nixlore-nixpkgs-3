From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-kafka: add missing gnugrep gnused and cureutils deps
Date: Fri, 06 Jul 2018 12:14:47 +0000
Message-ID: <43111.c403016568@nixpkgs.nixlore.dev>
In-Reply-To: <43111@nixpkgs.nixlore.dev>
References: <43111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43111#issuecomment-403016568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43111&attempt_id=5cb1590f-237b-4d61-b20d-ab5f677f3d86)

Attempted: apacheKafka

Partial log (click to expand)
```
/nix/store/l1h557ym1bhsm84cbl1jkzhkapqq5hpp-apache-kafka-2.12-1.1.0/bin/.kafka-delegation-tokens.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/l1h557ym1bhsm84cbl1jkzhkapqq5hpp-apache-kafka-2.12-1.1.0/bin/.kafka-consumer-groups.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/l1h557ym1bhsm84cbl1jkzhkapqq5hpp-apache-kafka-2.12-1.1.0/bin/.kafka-server-stop.sh-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/l1h557ym1bhsm84cbl1jkzhkapqq5hpp-apache-kafka-2.12-1.1.0/bin/.kafka-mirror-maker.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/l1h557ym1bhsm84cbl1jkzhkapqq5hpp-apache-kafka-2.12-1.1.0/bin/.kafka-console-producer.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/l1h557ym1bhsm84cbl1jkzhkapqq5hpp-apache-kafka-2.12-1.1.0/bin/.kafka-verifiable-consumer.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/l1h557ym1bhsm84cbl1jkzhkapqq5hpp-apache-kafka-2.12-1.1.0/bin/.kafka-delete-records.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/l1h557ym1bhsm84cbl1jkzhkapqq5hpp-apache-kafka-2.12-1.1.0/bin/.kafka-consumer-perf-test.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/l1h557ym1bhsm84cbl1jkzhkapqq5hpp-apache-kafka-2.12-1.1.0...
/nix/store/l1h557ym1bhsm84cbl1jkzhkapqq5hpp-apache-kafka-2.12-1.1.0
```
