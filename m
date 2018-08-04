From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.9.0 -> 1.10.0
Date: Sat, 04 Aug 2018 21:02:27 +0000
Message-ID: <44472.c410477460@nixpkgs.nixlore.dev>
In-Reply-To: <44472@nixpkgs.nixlore.dev>
References: <44472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44472#issuecomment-410477460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44472&attempt_id=29120ebc-aa76-4414-a80a-2c14301d1a44)

Attempted: netdata

Partial log (click to expand)
```
/nix/store/hnf5xkv2ck5979629jf376z1wv5l0nni-netdata-1.10.0/libexec/netdata/plugins.d/alarm-email.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/hnf5xkv2ck5979629jf376z1wv5l0nni-netdata-1.10.0/libexec/netdata/plugins.d/node.d.plugin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/hnf5xkv2ck5979629jf376z1wv5l0nni-netdata-1.10.0/libexec/netdata/plugins.d/alarm-test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/hnf5xkv2ck5979629jf376z1wv5l0nni-netdata-1.10.0/libexec/netdata/plugins.d/cgroup-network-helper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/hnf5xkv2ck5979629jf376z1wv5l0nni-netdata-1.10.0/libexec/netdata/plugins.d/charts.d.plugin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/hnf5xkv2ck5979629jf376z1wv5l0nni-netdata-1.10.0/libexec/netdata/plugins.d/fping.plugin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/hnf5xkv2ck5979629jf376z1wv5l0nni-netdata-1.10.0/libexec/netdata/plugins.d/tc-qos-helper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/hnf5xkv2ck5979629jf376z1wv5l0nni-netdata-1.10.0/libexec/netdata/python.d/python-modules-installer.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hnf5xkv2ck5979629jf376z1wv5l0nni-netdata-1.10.0...
moving /nix/store/hnf5xkv2ck5979629jf376z1wv5l0nni-netdata-1.10.0/sbin/* to /nix/store/hnf5xkv2ck5979629jf376z1wv5l0nni-netdata-1.10.0/bin
```
