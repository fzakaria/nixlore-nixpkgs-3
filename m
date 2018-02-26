From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-template: 0.18.1 -> 0.19.4
Date: Mon, 26 Feb 2018 02:12:40 +0000
Message-ID: <35601.c368370580@nixpkgs.nixlore.dev>
In-Reply-To: <35601@nixpkgs.nixlore.dev>
References: <35601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35601#issuecomment-368370580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35601&attempt_id=033a924c-7ccc-4e65-a5ab-5080a1d3d72a)

Partial log (click to expand)
```
/nix/store/vz5y74ww8l97p1hlzhd3dibzscya1clv-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/vz5y74ww8l97p1hlzhd3dibzscya1clv-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/vz5y74ww8l97p1hlzhd3dibzscya1clv-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/github.com/SermoDigital/jose/_test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/vz5y74ww8l97p1hlzhd3dibzscya1clv-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/github.com/gocql/gocql/integration.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/vz5y74ww8l97p1hlzhd3dibzscya1clv-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e"
/nix/store/vz5y74ww8l97p1hlzhd3dibzscya1clv-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/github.com/lib/pq/.travis.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/vz5y74ww8l97p1hlzhd3dibzscya1clv-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/scripts/deps.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/vz5y74ww8l97p1hlzhd3dibzscya1clv-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/scripts/compile.sh: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-consul-template-0.19.4.drv-0 in /nix/store/vz5y74ww8l97p1hlzhd3dibzscya1clv-consul-template-0.19.4...
/nix/store/3s9an36qfjcarbdz0vjbgj08la6p0wan-consul-template-0.19.4-bin
```
