From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: 3.1.6 -> 3.3.1
Date: Mon, 26 Feb 2018 08:31:20 +0000
Message-ID: <35635.c368425130@nixpkgs.nixlore.dev>
In-Reply-To: <35635@nixpkgs.nixlore.dev>
References: <35635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35635#issuecomment-368425130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35635&attempt_id=6272247d-f138-4add-b1aa-bc98ee215153)

Partial log (click to expand)
```
/nix/store/xrfgzm7pd29sbravyvycwkc7wdvabfnk-etcd-3.3.1/share/go/src/github.com/coreos/etcd/hack/scripts-dev/docker-dns-srv/certs-gateway/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/xrfgzm7pd29sbravyvycwkc7wdvabfnk-etcd-3.3.1/share/go/src/github.com/coreos/etcd/hack/scripts-dev/docker-dns-srv/certs-wildcard/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xrfgzm7pd29sbravyvycwkc7wdvabfnk-etcd-3.3.1/share/go/src/github.com/coreos/etcd/hack/scripts-dev/docker-dns-srv/certs-wildcard/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/xrfgzm7pd29sbravyvycwkc7wdvabfnk-etcd-3.3.1/share/go/src/github.com/coreos/etcd/hack/scripts-dev/docker-static-ip/certs/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xrfgzm7pd29sbravyvycwkc7wdvabfnk-etcd-3.3.1/share/go/src/github.com/coreos/etcd/hack/scripts-dev/docker-static-ip/certs/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/xrfgzm7pd29sbravyvycwkc7wdvabfnk-etcd-3.3.1/share/go/src/github.com/coreos/etcd/hack/scripts-dev/docker-static-ip/certs-metrics-proxy/gencerts.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/xrfgzm7pd29sbravyvycwkc7wdvabfnk-etcd-3.3.1/share/go/src/github.com/coreos/etcd/hack/scripts-dev/docker-static-ip/certs-metrics-proxy/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/xrfgzm7pd29sbravyvycwkc7wdvabfnk-etcd-3.3.1/share/go/src/github.com/coreos/etcd/hack/patch/cherrypick.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-etcd-3.3.1.drv-0 in /nix/store/xrfgzm7pd29sbravyvycwkc7wdvabfnk-etcd-3.3.1...
/nix/store/bv1hwms0avpnxymgsvwyw9j3n8578k24-etcd-3.3.1-bin
```
