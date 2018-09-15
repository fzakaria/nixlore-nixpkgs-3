From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flink: 1.5 -> 1.6
Date: Sat, 15 Sep 2018 10:23:39 +0000
Message-ID: <46659.c421549896@nixpkgs.nixlore.dev>
In-Reply-To: <46659@nixpkgs.nixlore.dev>
References: <46659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46659#issuecomment-421549896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46659&attempt_id=0a04f5cb-c697-409f-bae9-4c514d1f20da)

Attempted: flink, flink_1_5

Partial log (click to expand)
```
/nix/store/c1j1pasp2bnzbx7zkywmgyp8h7nm2bwj-flink-1.6.0/opt/flink/bin/start-cluster.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/c1j1pasp2bnzbx7zkywmgyp8h7nm2bwj-flink-1.6.0/opt/flink/bin/start-scala-shell.sh: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/c1j1pasp2bnzbx7zkywmgyp8h7nm2bwj-flink-1.6.0/opt/flink/bin/start-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/c1j1pasp2bnzbx7zkywmgyp8h7nm2bwj-flink-1.6.0/opt/flink/bin/stop-cluster.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/c1j1pasp2bnzbx7zkywmgyp8h7nm2bwj-flink-1.6.0/opt/flink/bin/stop-zookeeper-quorum.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/c1j1pasp2bnzbx7zkywmgyp8h7nm2bwj-flink-1.6.0/opt/flink/bin/taskmanager.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/c1j1pasp2bnzbx7zkywmgyp8h7nm2bwj-flink-1.6.0/opt/flink/bin/yarn-session.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/c1j1pasp2bnzbx7zkywmgyp8h7nm2bwj-flink-1.6.0/opt/flink/bin/zookeeper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/c1j1pasp2bnzbx7zkywmgyp8h7nm2bwj-flink-1.6.0
/nix/store/xdb2vw9ypwjxhkf7p9w2mm17akizv9ym-flink-1.5.3
```
