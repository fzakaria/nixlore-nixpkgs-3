From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flink: 1.6.0 -> 1.6.1
Date: Mon, 01 Oct 2018 18:35:42 +0000
Message-ID: <47606.c426015547@nixpkgs.nixlore.dev>
In-Reply-To: <47606@nixpkgs.nixlore.dev>
References: <47606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47606#issuecomment-426015547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47606&attempt_id=ac31f5cd-25e6-46d1-8fc7-f5a914ee4fc0)

Attempted: flink, flink_1_5

Partial log (click to expand)
```
/nix/store/lnwhqyzzi1dkm48rh02v0wcdcbx3nl0f-flink-1.6.1/opt/flink/bin/stop-cluster.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/lnwhqyzzi1dkm48rh02v0wcdcbx3nl0f-flink-1.6.1/opt/flink/bin/flink-daemon.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/lnwhqyzzi1dkm48rh02v0wcdcbx3nl0f-flink-1.6.1/opt/flink/bin/flink: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/lnwhqyzzi1dkm48rh02v0wcdcbx3nl0f-flink-1.6.1/opt/flink/bin/stop-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/lnwhqyzzi1dkm48rh02v0wcdcbx3nl0f-flink-1.6.1/opt/flink/bin/jobmanager.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/lnwhqyzzi1dkm48rh02v0wcdcbx3nl0f-flink-1.6.1/opt/flink/bin/start-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/lnwhqyzzi1dkm48rh02v0wcdcbx3nl0f-flink-1.6.1/opt/flink/bin/mesos-appmaster-job.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/lnwhqyzzi1dkm48rh02v0wcdcbx3nl0f-flink-1.6.1...
/nix/store/lnwhqyzzi1dkm48rh02v0wcdcbx3nl0f-flink-1.6.1
/nix/store/qrgjzxgvjv6xzdblmais80bqk9c5zwck-flink-1.5.4
```
