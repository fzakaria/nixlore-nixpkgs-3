From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.1.2 -> 5.1.3
Date: Wed, 16 May 2018 23:42:11 +0000
Message-ID: <40621.c389699572@nixpkgs.nixlore.dev>
In-Reply-To: <40621@nixpkgs.nixlore.dev>
References: <40621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40621#issuecomment-389699572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40621&attempt_id=a8d08132-5102-4313-af0f-573a0e70001a)

Attempted: grafana

Partial log (click to expand)
```
/nix/store/dg9rpx8n6q6sw5ahh18pi45mnnbj7bc8-grafana-5.1.3/share/go/src/github.com/grafana/grafana/scripts/import_many_dashboards.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/dg9rpx8n6q6sw5ahh18pi45mnnbj7bc8-grafana-5.1.3/share/go/src/github.com/grafana/grafana/packaging/rpm/control/posttrans: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/dg9rpx8n6q6sw5ahh18pi45mnnbj7bc8-grafana-5.1.3/share/go/src/github.com/grafana/grafana/packaging/rpm/control/postinst: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/dg9rpx8n6q6sw5ahh18pi45mnnbj7bc8-grafana-5.1.3/share/go/src/github.com/grafana/grafana/packaging/rpm/init.d/grafana-server: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/dg9rpx8n6q6sw5ahh18pi45mnnbj7bc8-grafana-5.1.3/share/go/src/github.com/grafana/grafana/packaging/publish/publish_testing.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/dg9rpx8n6q6sw5ahh18pi45mnnbj7bc8-grafana-5.1.3/share/go/src/github.com/grafana/grafana/packaging/publish/publish_both.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/dg9rpx8n6q6sw5ahh18pi45mnnbj7bc8-grafana-5.1.3/share/go/src/github.com/grafana/grafana/packaging/deb/control/postinst: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/dg9rpx8n6q6sw5ahh18pi45mnnbj7bc8-grafana-5.1.3/share/go/src/github.com/grafana/grafana/packaging/deb/init.d/grafana-server: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/dg9rpx8n6q6sw5ahh18pi45mnnbj7bc8-grafana-5.1.3/share/go/src/github.com/grafana/grafana/packaging/mac/bin/grafana: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/dg9rpx8n6q6sw5ahh18pi45mnnbj7bc8-grafana-5.1.3...
```
