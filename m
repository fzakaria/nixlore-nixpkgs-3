From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.0 -> 5.2.1
Date: Fri, 29 Jun 2018 11:55:22 +0000
Message-ID: <42763.c401332376@nixpkgs.nixlore.dev>
In-Reply-To: <42763@nixpkgs.nixlore.dev>
References: <42763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42763#issuecomment-401332376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42763&attempt_id=a564b3f5-5091-45b5-8ee5-7b8cec103c29)

Attempted: grafana

Partial log (click to expand)
```
/nix/store/qdvqd5vbzmp6niypql5nwypb7wbh5s9p-grafana-5.2.1/share/go/src/github.com/grafana/grafana/packaging/deb/init.d/grafana-server: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/qdvqd5vbzmp6niypql5nwypb7wbh5s9p-grafana-5.2.1/share/go/src/github.com/grafana/grafana/packaging/deb/control/postinst: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qdvqd5vbzmp6niypql5nwypb7wbh5s9p-grafana-5.2.1/share/go/src/github.com/grafana/grafana/packaging/mac/bin/grafana: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/qdvqd5vbzmp6niypql5nwypb7wbh5s9p-grafana-5.2.1/share/go/src/github.com/grafana/grafana/packaging/rpm/init.d/grafana-server: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/qdvqd5vbzmp6niypql5nwypb7wbh5s9p-grafana-5.2.1/share/go/src/github.com/grafana/grafana/packaging/rpm/control/postinst: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qdvqd5vbzmp6niypql5nwypb7wbh5s9p-grafana-5.2.1/share/go/src/github.com/grafana/grafana/packaging/rpm/control/posttrans: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/qdvqd5vbzmp6niypql5nwypb7wbh5s9p-grafana-5.2.1/share/go/src/github.com/grafana/grafana/packaging/publish/publish_both.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/qdvqd5vbzmp6niypql5nwypb7wbh5s9p-grafana-5.2.1/share/go/src/github.com/grafana/grafana/packaging/publish/publish_testing.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/qdvqd5vbzmp6niypql5nwypb7wbh5s9p-grafana-5.2.1...
```
