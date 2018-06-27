From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.4 -> 5.2.0, replace hard coded version
Date: Wed, 27 Jun 2018 14:01:51 +0000
Message-ID: <42653.c400682527@nixpkgs.nixlore.dev>
In-Reply-To: <42653@nixpkgs.nixlore.dev>
References: <42653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42653#issuecomment-400682527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42653&attempt_id=18aec2b0-57a3-4c84-a21f-31581f7b5781)

Attempted: grafana

Partial log (click to expand)
```
/nix/store/2lzs7kd3yk0ngklwsjqmm3xvy914b98d-grafana-5.2.0/share/go/src/github.com/grafana/grafana/docker/blocks/graphite1/conf/etc/my_init.d/01_conf_init.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/2lzs7kd3yk0ngklwsjqmm3xvy914b98d-grafana-5.2.0/share/go/src/github.com/grafana/grafana/docker/blocks/graphite1/conf/usr/local/bin/manage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/2lzs7kd3yk0ngklwsjqmm3xvy914b98d-grafana-5.2.0/share/go/src/github.com/grafana/grafana/docker/blocks/smtp/bootstrap.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/2lzs7kd3yk0ngklwsjqmm3xvy914b98d-grafana-5.2.0/share/go/src/github.com/grafana/grafana/docker/debtest/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/2lzs7kd3yk0ngklwsjqmm3xvy914b98d-grafana-5.2.0/share/go/src/github.com/grafana/grafana/docker/create_docker_compose.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/2lzs7kd3yk0ngklwsjqmm3xvy914b98d-grafana-5.2.0/share/go/src/github.com/grafana/grafana/docker/rpmtest/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/2lzs7kd3yk0ngklwsjqmm3xvy914b98d-grafana-5.2.0/share/go/src/github.com/grafana/grafana/docker/buildcontainer/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/2lzs7kd3yk0ngklwsjqmm3xvy914b98d-grafana-5.2.0/share/go/src/github.com/grafana/grafana/docker/buildcontainer/build_circle.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/2lzs7kd3yk0ngklwsjqmm3xvy914b98d-grafana-5.2.0/share/go/src/github.com/grafana/grafana/docker/buildcontainer/run_circle.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/2lzs7kd3yk0ngklwsjqmm3xvy914b98d-grafana-5.2.0...
```
