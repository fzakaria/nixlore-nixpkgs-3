From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confd: 0.9.0 -> 0.11.0
Date: Mon, 26 Feb 2018 03:13:34 +0000
Message-ID: <35603.c368378399@nixpkgs.nixlore.dev>
In-Reply-To: <35603@nixpkgs.nixlore.dev>
References: <35603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35603#issuecomment-368378399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35603&attempt_id=59624818-d50b-4243-8202-3360b2dc3bf0)

Partial log (click to expand)
```
/nix/store/a3skyr0ffmphjn64yyjbsf9xd8qp6avi-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/install: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/a3skyr0ffmphjn64yyjbsf9xd8qp6avi-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/test: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/a3skyr0ffmphjn64yyjbsf9xd8qp6avi-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/integration/redis/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/a3skyr0ffmphjn64yyjbsf9xd8qp6avi-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/integration/dynamodb/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/a3skyr0ffmphjn64yyjbsf9xd8qp6avi-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/integration/consul/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/a3skyr0ffmphjn64yyjbsf9xd8qp6avi-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/integration/rancher/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/a3skyr0ffmphjn64yyjbsf9xd8qp6avi-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/contrib/generate-changelog.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/a3skyr0ffmphjn64yyjbsf9xd8qp6avi-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/clean: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/a3skyr0ffmphjn64yyjbsf9xd8qp6avi-confd-0.11.0/share/go/src/github.com/kelseyhightower/confd/build: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/59aqr071nkdiid9qazi6a21ap1nzg7k3-confd-0.11.0-bin
```
