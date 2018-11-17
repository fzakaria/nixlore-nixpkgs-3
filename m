From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata: 1.10.0 -> 1.11.0
Date: Sat, 17 Nov 2018 15:02:24 +0000
Message-ID: <50459.c439623455@nixpkgs.nixlore.dev>
In-Reply-To: <50459@nixpkgs.nixlore.dev>
References: <50459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50459#issuecomment-439623455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50459&attempt_id=cd63b166-4619-4373-8d2a-488e2fa95e66)

Attempted: netdata

Partial log (click to expand)
```
/nix/store/lrl54ygmarisd9p6jdx2f273m59ggp8q-netdata-1.11.0/libexec/netdata/plugins.d/python.d.plugin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/lrl54ygmarisd9p6jdx2f273m59ggp8q-netdata-1.11.0/libexec/netdata/plugins.d/tc-qos-helper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/lrl54ygmarisd9p6jdx2f273m59ggp8q-netdata-1.11.0/libexec/netdata/plugins.d/alarm-email.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/lrl54ygmarisd9p6jdx2f273m59ggp8q-netdata-1.11.0/libexec/netdata/plugins.d/fping.plugin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/lrl54ygmarisd9p6jdx2f273m59ggp8q-netdata-1.11.0/libexec/netdata/plugins.d/alarm-notify.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/lrl54ygmarisd9p6jdx2f273m59ggp8q-netdata-1.11.0/libexec/netdata/plugins.d/cgroup-network-helper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/lrl54ygmarisd9p6jdx2f273m59ggp8q-netdata-1.11.0/libexec/netdata/plugins.d/charts.d.dryrun-helper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/lrl54ygmarisd9p6jdx2f273m59ggp8q-netdata-1.11.0/libexec/netdata/plugins.d/node.d.plugin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/lrl54ygmarisd9p6jdx2f273m59ggp8q-netdata-1.11.0...
moving /nix/store/lrl54ygmarisd9p6jdx2f273m59ggp8q-netdata-1.11.0/sbin/* to /nix/store/lrl54ygmarisd9p6jdx2f273m59ggp8q-netdata-1.11.0/bin
```
