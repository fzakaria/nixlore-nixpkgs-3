From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flink: 1.4.0 -> 1.4.2
Date: Thu, 15 Mar 2018 01:57:46 +0000
Message-ID: <37006.c373234686@nixpkgs.nixlore.dev>
In-Reply-To: <37006@nixpkgs.nixlore.dev>
References: <37006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37006#issuecomment-373234686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37006&attempt_id=6437b96e-14f3-4bf3-b23e-8eea5b70f41b)

Attempted: flink

Partial log (click to expand)
```
/nix/store/h9p7fxfp6j3igpgpfn9m5g7zzfdrni44-flink-1.4.2/opt/flink/bin/start-local.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/h9p7fxfp6j3igpgpfn9m5g7zzfdrni44-flink-1.4.2/opt/flink/bin/start-scala-shell.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/h9p7fxfp6j3igpgpfn9m5g7zzfdrni44-flink-1.4.2/opt/flink/bin/start-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/h9p7fxfp6j3igpgpfn9m5g7zzfdrni44-flink-1.4.2/opt/flink/bin/stop-cluster.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/h9p7fxfp6j3igpgpfn9m5g7zzfdrni44-flink-1.4.2/opt/flink/bin/stop-local.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/h9p7fxfp6j3igpgpfn9m5g7zzfdrni44-flink-1.4.2/opt/flink/bin/stop-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/h9p7fxfp6j3igpgpfn9m5g7zzfdrni44-flink-1.4.2/opt/flink/bin/taskmanager.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/h9p7fxfp6j3igpgpfn9m5g7zzfdrni44-flink-1.4.2/opt/flink/bin/yarn-session.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/h9p7fxfp6j3igpgpfn9m5g7zzfdrni44-flink-1.4.2/opt/flink/bin/zookeeper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/h9p7fxfp6j3igpgpfn9m5g7zzfdrni44-flink-1.4.2
```
