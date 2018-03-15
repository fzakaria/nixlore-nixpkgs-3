From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flink: 1.4.0 -> 1.4.2
Date: Thu, 15 Mar 2018 01:57:26 +0000
Message-ID: <37006.c373234626@nixpkgs.nixlore.dev>
In-Reply-To: <37006@nixpkgs.nixlore.dev>
References: <37006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37006#issuecomment-373234626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37006&attempt_id=031c67a6-9050-49ce-8d90-746d0092686f)

Attempted: flink

Partial log (click to expand)
```
/nix/store/72g4zgj8r1l3r8mqs0qg7zc9z72jp7ad-flink-1.4.2/opt/flink/bin/start-cluster.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/72g4zgj8r1l3r8mqs0qg7zc9z72jp7ad-flink-1.4.2/opt/flink/bin/taskmanager.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/72g4zgj8r1l3r8mqs0qg7zc9z72jp7ad-flink-1.4.2/opt/flink/bin/flink: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/72g4zgj8r1l3r8mqs0qg7zc9z72jp7ad-flink-1.4.2/opt/flink/bin/jobmanager.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/72g4zgj8r1l3r8mqs0qg7zc9z72jp7ad-flink-1.4.2/opt/flink/bin/start-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/72g4zgj8r1l3r8mqs0qg7zc9z72jp7ad-flink-1.4.2/opt/flink/bin/mesos-appmaster-flip6-job.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/72g4zgj8r1l3r8mqs0qg7zc9z72jp7ad-flink-1.4.2/opt/flink/bin/yarn-session.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/72g4zgj8r1l3r8mqs0qg7zc9z72jp7ad-flink-1.4.2/opt/flink/bin/flink-console.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-flink-1.4.2.drv-0 in /nix/store/72g4zgj8r1l3r8mqs0qg7zc9z72jp7ad-flink-1.4.2...
/nix/store/72g4zgj8r1l3r8mqs0qg7zc9z72jp7ad-flink-1.4.2
```
