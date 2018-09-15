From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flink: 1.5 -> 1.6
Date: Sat, 15 Sep 2018 10:23:04 +0000
Message-ID: <46659.c421549864@nixpkgs.nixlore.dev>
In-Reply-To: <46659@nixpkgs.nixlore.dev>
References: <46659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46659#issuecomment-421549864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46659&attempt_id=9aca5a07-4c16-4f7a-ac0e-eaa18d4d021e)

Attempted: flink, flink_1_5

Partial log (click to expand)
```
/nix/store/fj3as4jizz6vj6aw87z79ga34qrq40li-flink-1.6.0/opt/flink/bin/taskmanager.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/fj3as4jizz6vj6aw87z79ga34qrq40li-flink-1.6.0/opt/flink/bin/flink: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/fj3as4jizz6vj6aw87z79ga34qrq40li-flink-1.6.0/opt/flink/bin/jobmanager.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/fj3as4jizz6vj6aw87z79ga34qrq40li-flink-1.6.0/opt/flink/bin/start-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/fj3as4jizz6vj6aw87z79ga34qrq40li-flink-1.6.0/opt/flink/bin/yarn-session.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/fj3as4jizz6vj6aw87z79ga34qrq40li-flink-1.6.0/opt/flink/bin/standalone-job.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/fj3as4jizz6vj6aw87z79ga34qrq40li-flink-1.6.0/opt/flink/bin/flink-console.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/fj3as4jizz6vj6aw87z79ga34qrq40li-flink-1.6.0...
/nix/store/fj3as4jizz6vj6aw87z79ga34qrq40li-flink-1.6.0
/nix/store/ax6vihipmwyx5c8clpj48wi41nkah493-flink-1.5.3
```
