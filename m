From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.0 -> 5.1.1
Date: Mon, 07 May 2018 14:10:50 +0000
Message-ID: <40127.c387077110@nixpkgs.nixlore.dev>
In-Reply-To: <40127@nixpkgs.nixlore.dev>
References: <40127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40127#issuecomment-387077110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40127&attempt_id=1cdc42d3-8534-4aec-b268-a7e679a802ae)

Attempted: grafana

Partial log (click to expand)
```
/nix/store/bj4v1hvk0yd2fi1zscqdwcl704qsvrbr-grafana-5.1.1/share/go/src/github.com/grafana/grafana/docker/blocks/graphite1/conf/usr/local/bin/manage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/bj4v1hvk0yd2fi1zscqdwcl704qsvrbr-grafana-5.1.1/share/go/src/github.com/grafana/grafana/docker/blocks/smtp/bootstrap.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/bj4v1hvk0yd2fi1zscqdwcl704qsvrbr-grafana-5.1.1/share/go/src/github.com/grafana/grafana/docker/debtest/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/bj4v1hvk0yd2fi1zscqdwcl704qsvrbr-grafana-5.1.1/share/go/src/github.com/grafana/grafana/docker/buildcontainer/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/bj4v1hvk0yd2fi1zscqdwcl704qsvrbr-grafana-5.1.1/share/go/src/github.com/grafana/grafana/docker/buildcontainer/run_circle.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/bj4v1hvk0yd2fi1zscqdwcl704qsvrbr-grafana-5.1.1/share/go/src/github.com/grafana/grafana/docker/buildcontainer/build_circle.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/bj4v1hvk0yd2fi1zscqdwcl704qsvrbr-grafana-5.1.1/share/go/src/github.com/grafana/grafana/docker/create_docker_compose.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/bj4v1hvk0yd2fi1zscqdwcl704qsvrbr-grafana-5.1.1/share/go/src/github.com/grafana/grafana/docs/publish.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/bj4v1hvk0yd2fi1zscqdwcl704qsvrbr-grafana-5.1.1...
```
