From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confd: 0.9.0 -> 0.11.0
Date: Mon, 26 Feb 2018 03:12:47 +0000
Message-ID: <35603.c368378292@nixpkgs.nixlore.dev>
In-Reply-To: <35603@nixpkgs.nixlore.dev>
References: <35603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35603#issuecomment-368378292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35603&attempt_id=ef938ef0-a81b-42ac-a483-7364cc0e4eca)

Partial log (click to expand)
```
/nix/store/zdj9gqfw8gxd5ijikibdzz4ks8ck3n6a-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/build: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/zdj9gqfw8gxd5ijikibdzz4ks8ck3n6a-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/integration/dynamodb/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/zdj9gqfw8gxd5ijikibdzz4ks8ck3n6a-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/integration/redis/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/zdj9gqfw8gxd5ijikibdzz4ks8ck3n6a-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/integration/consul/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/zdj9gqfw8gxd5ijikibdzz4ks8ck3n6a-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/integration/rancher/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/zdj9gqfw8gxd5ijikibdzz4ks8ck3n6a-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/clean: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/zdj9gqfw8gxd5ijikibdzz4ks8ck3n6a-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/contrib/generate-changelog.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/zdj9gqfw8gxd5ijikibdzz4ks8ck3n6a-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/install: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-confd-0.11.0.drv-0 in /nix/store/zdj9gqfw8gxd5ijikibdzz4ks8ck3n6a-confd-0.11.0...
/nix/store/fy2xdlmav7xg0qqb4v8ck8qw0g2krfvv-confd-0.11.0-bin
```
