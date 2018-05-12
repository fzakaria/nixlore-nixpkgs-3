From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/kafka: fix and refactor tests
Date: Sat, 12 May 2018 00:45:38 +0000
Message-ID: <40390.c388517939@nixpkgs.nixlore.dev>
In-Reply-To: <40390@nixpkgs.nixlore.dev>
References: <40390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40390#issuecomment-388517939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40390&attempt_id=184fa042-d680-48b4-a915-f3c13c822e77)

Attempted: tests.kafka.kafka_1_0

Partial log (click to expand)
```
kafka: exit status 0
zookeeper1: running command: sync
zookeeper1: exit status 0
test script finished in 106.16s
cleaning up
killing kafka (pid 593)
killing zookeeper1 (pid 605)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/qvxsjyrmj9h38hsn5771jv05s7ipybfg-vm-test-run-kafka_1_0
```
