From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.9.0 -> 1.10.0
Date: Sat, 04 Aug 2018 21:06:33 +0000
Message-ID: <44472.c410477652@nixpkgs.nixlore.dev>
In-Reply-To: <44472@nixpkgs.nixlore.dev>
References: <44472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44472#issuecomment-410477652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44472&attempt_id=ddb218ef-a87a-4f58-889f-5e3a4db360c7)

Attempted: netdata

Partial log (click to expand)
```
/nix/store/shq65l9j1hsnw66nq8666giag71jjzam-netdata-1.10.0/libexec/netdata/plugins.d/charts.d.plugin: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
/nix/store/shq65l9j1hsnw66nq8666giag71jjzam-netdata-1.10.0/libexec/netdata/plugins.d/charts.d.dryrun-helper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
/nix/store/shq65l9j1hsnw66nq8666giag71jjzam-netdata-1.10.0/libexec/netdata/plugins.d/cgroup-network-helper.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
/nix/store/shq65l9j1hsnw66nq8666giag71jjzam-netdata-1.10.0/libexec/netdata/plugins.d/cgroup-name.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
/nix/store/shq65l9j1hsnw66nq8666giag71jjzam-netdata-1.10.0/libexec/netdata/plugins.d/alarm-test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
/nix/store/shq65l9j1hsnw66nq8666giag71jjzam-netdata-1.10.0/libexec/netdata/plugins.d/alarm-notify.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
/nix/store/shq65l9j1hsnw66nq8666giag71jjzam-netdata-1.10.0/libexec/netdata/plugins.d/alarm-email.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/shq65l9j1hsnw66nq8666giag71jjzam-netdata-1.10.0...
moving /nix/store/shq65l9j1hsnw66nq8666giag71jjzam-netdata-1.10.0/sbin/* to /nix/store/shq65l9j1hsnw66nq8666giag71jjzam-netdata-1.10.0/bin
/nix/store/shq65l9j1hsnw66nq8666giag71jjzam-netdata-1.10.0
```
