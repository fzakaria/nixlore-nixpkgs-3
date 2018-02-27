From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kompose: 1.5.0 -> 1.9.0
Date: Tue, 27 Feb 2018 05:16:24 +0000
Message-ID: <35743.c368750346@nixpkgs.nixlore.dev>
In-Reply-To: <35743@nixpkgs.nixlore.dev>
References: <35743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35743#issuecomment-368750346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35743&attempt_id=8f4cd5eb-b6c1-4b32-87d8-52ff96f7668b)

Partial log (click to expand)
```
/nix/store/xsvh0am405ik0alv4hap91g6shzkcyqg-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/tests/v3-redis-replica.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xsvh0am405ik0alv4hap91g6shzkcyqg-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/tests/v3-redis.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xsvh0am405ik0alv4hap91g6shzkcyqg-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/tests/routes-service-expose-hostname.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xsvh0am405ik0alv4hap91g6shzkcyqg-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/tests/routes-service-expose-true.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xsvh0am405ik0alv4hap91g6shzkcyqg-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/tests/redis-replica-2.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xsvh0am405ik0alv4hap91g6shzkcyqg-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xsvh0am405ik0alv4hap91g6shzkcyqg-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_k8s/kubernetes.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xsvh0am405ik0alv4hap91g6shzkcyqg-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_k8s/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-kompose-1.9.0.drv-0 in /nix/store/xsvh0am405ik0alv4hap91g6shzkcyqg-kompose-1.9.0...
/nix/store/lbk05ajkfj5za1zgz0haz57sfipiv38y-kompose-1.9.0-bin
```
