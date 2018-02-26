From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confd: 0.9.0 -> 0.11.0
Date: Mon, 26 Feb 2018 03:13:12 +0000
Message-ID: <35603.c368378348@nixpkgs.nixlore.dev>
In-Reply-To: <35603@nixpkgs.nixlore.dev>
References: <35603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35603#issuecomment-368378348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35603&attempt_id=a6a2655f-efdf-4b5e-b54c-75a0aec28b1c)

Partial log (click to expand)
```
/nix/store/agwy616ydss2cvwzdkdna8yl2drkf1dg-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/clean: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/agwy616ydss2cvwzdkdna8yl2drkf1dg-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/contrib/generate-changelog.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/agwy616ydss2cvwzdkdna8yl2drkf1dg-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/install: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/agwy616ydss2cvwzdkdna8yl2drkf1dg-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/integration/consul/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/agwy616ydss2cvwzdkdna8yl2drkf1dg-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/integration/dynamodb/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/agwy616ydss2cvwzdkdna8yl2drkf1dg-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/integration/rancher/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/agwy616ydss2cvwzdkdna8yl2drkf1dg-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/integration/redis/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/agwy616ydss2cvwzdkdna8yl2drkf1dg-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/agwy616ydss2cvwzdkdna8yl2drkf1dg-confd-0.11.0...
/nix/store/jcixa0wdgd29pzj7djyd327yx6mg3pdf-confd-0.11.0-bin
```
