From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: 3.1.6 -> 3.3.1
Date: Mon, 26 Feb 2018 06:53:51 +0000
Message-ID: <35635.c368406875@nixpkgs.nixlore.dev>
In-Reply-To: <35635@nixpkgs.nixlore.dev>
References: <35635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35635#issuecomment-368406875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35635&attempt_id=a8257dee-517f-445f-82f4-eeb65d888324)

Partial log (click to expand)
```
/nix/store/lg81bcpcypa26ay92lyn46lsiiq251pa-etcd-3.3.1/share/go/src/github.com/coreos/etcd/tools/functional-tester/scripts/agent-1.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lg81bcpcypa26ay92lyn46lsiiq251pa-etcd-3.3.1/share/go/src/github.com/coreos/etcd/tools/functional-tester/scripts/agent-2.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lg81bcpcypa26ay92lyn46lsiiq251pa-etcd-3.3.1/share/go/src/github.com/coreos/etcd/tools/functional-tester/scripts/agent-3.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lg81bcpcypa26ay92lyn46lsiiq251pa-etcd-3.3.1/share/go/src/github.com/coreos/etcd/tools/functional-tester/scripts/tester-limit.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lg81bcpcypa26ay92lyn46lsiiq251pa-etcd-3.3.1/share/go/src/github.com/coreos/etcd/tools/functional-tester/scripts/tester-runner.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lg81bcpcypa26ay92lyn46lsiiq251pa-etcd-3.3.1/share/go/src/github.com/coreos/etcd/tools/functional-tester/scripts/tester.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lg81bcpcypa26ay92lyn46lsiiq251pa-etcd-3.3.1/share/go/src/github.com/coreos/etcd/tools/local-tester/bridge.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/lg81bcpcypa26ay92lyn46lsiiq251pa-etcd-3.3.1/share/go/src/github.com/coreos/etcd/tools/local-tester/faults.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/lg81bcpcypa26ay92lyn46lsiiq251pa-etcd-3.3.1...
/nix/store/23pncgxd11dw6mi3g7jppkl1fkb1inss-etcd-3.3.1-bin
```
