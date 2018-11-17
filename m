From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: fix python plugins
Date: Sat, 17 Nov 2018 16:03:25 +0000
Message-ID: <50509.c439627595@nixpkgs.nixlore.dev>
In-Reply-To: <50509@nixpkgs.nixlore.dev>
References: <50509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50509#issuecomment-439627595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50509&attempt_id=b225220c-ba7f-4c1b-a634-543be2913a97)

Attempted: netdata

Partial log (click to expand)
```
/nix/store/dr2vyh26w7j8wapwirkpj3lcgp0gc55y-netdata-1.11.0/libexec/netdata/plugins.d/alarm-test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dr2vyh26w7j8wapwirkpj3lcgp0gc55y-netdata-1.11.0/libexec/netdata/plugins.d/cgroup-name.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dr2vyh26w7j8wapwirkpj3lcgp0gc55y-netdata-1.11.0/libexec/netdata/plugins.d/cgroup-network-helper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dr2vyh26w7j8wapwirkpj3lcgp0gc55y-netdata-1.11.0/libexec/netdata/plugins.d/charts.d.dryrun-helper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dr2vyh26w7j8wapwirkpj3lcgp0gc55y-netdata-1.11.0/libexec/netdata/plugins.d/charts.d.plugin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dr2vyh26w7j8wapwirkpj3lcgp0gc55y-netdata-1.11.0/libexec/netdata/plugins.d/fping.plugin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dr2vyh26w7j8wapwirkpj3lcgp0gc55y-netdata-1.11.0/libexec/netdata/plugins.d/node.d.plugin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dr2vyh26w7j8wapwirkpj3lcgp0gc55y-netdata-1.11.0/libexec/netdata/plugins.d/python.d.plugin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/dr2vyh26w7j8wapwirkpj3lcgp0gc55y-netdata-1.11.0/libexec/netdata/plugins.d/tc-qos-helper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
moving /nix/store/dr2vyh26w7j8wapwirkpj3lcgp0gc55y-netdata-1.11.0/sbin/* to /nix/store/dr2vyh26w7j8wapwirkpj3lcgp0gc55y-netdata-1.11.0/bin
```
