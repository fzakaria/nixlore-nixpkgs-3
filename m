From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kompose: 1.5.0 -> 1.9.0
Date: Tue, 27 Feb 2018 05:15:23 +0000
Message-ID: <35743.c368750213@nixpkgs.nixlore.dev>
In-Reply-To: <35743@nixpkgs.nixlore.dev>
References: <35743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35743#issuecomment-368750213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35743&attempt_id=7f4a8a96-276d-4648-8bf5-75927656ce39)

Partial log (click to expand)
```
/nix/store/ah3200h024k9s2imnqx9vzrkyajkk92m-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/tests/routes-service-expose-true.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ah3200h024k9s2imnqx9vzrkyajkk92m-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/tests/v2-env.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ah3200h024k9s2imnqx9vzrkyajkk92m-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/tests/v3-deploy.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ah3200h024k9s2imnqx9vzrkyajkk92m-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/tests/v3-env.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ah3200h024k9s2imnqx9vzrkyajkk92m-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/tests/v3-redis-replica.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ah3200h024k9s2imnqx9vzrkyajkk92m-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/tests/v3-redis.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ah3200h024k9s2imnqx9vzrkyajkk92m-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_in_openshift/tests/v3-restart.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ah3200h024k9s2imnqx9vzrkyajkk92m-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_k8s/kubernetes.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ah3200h024k9s2imnqx9vzrkyajkk92m-kompose-1.9.0/share/go/src/github.com/kubernetes/kompose/script/test_k8s/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/868mx66j393f9csb1741nkk3a74jhxf1-kompose-1.9.0-bin
```
