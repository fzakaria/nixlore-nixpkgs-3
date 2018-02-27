From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kapacitor: 1.0.0 -> 1.4.0
Date: Tue, 27 Feb 2018 05:15:48 +0000
Message-ID: <35739.c368750268@nixpkgs.nixlore.dev>
In-Reply-To: <35739@nixpkgs.nixlore.dev>
References: <35739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35739#issuecomment-368750268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35739&attempt_id=a355a25b-010d-4152-9760-207655370409)

Partial log (click to expand)
```
/nix/store/lpm7hcz731zndas8bpk9gi09gdryy5ma-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/vendor/github.com/influxdata/influxdb/package.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lpm7hcz731zndas8bpk9gi09gdryy5ma-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/vendor/github.com/influxdata/influxdb/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lpm7hcz731zndas8bpk9gi09gdryy5ma-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/vendor/k8s.io/client-go/copy.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lpm7hcz731zndas8bpk9gi09gdryy5ma-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lpm7hcz731zndas8bpk9gi09gdryy5ma-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lpm7hcz731zndas8bpk9gi09gdryy5ma-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -e"
/nix/store/lpm7hcz731zndas8bpk9gi09gdryy5ma-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/lpm7hcz731zndas8bpk9gi09gdryy5ma-kapacitor-1.4.0/share/go/src/github.com/influxdata/kapacitor/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/lpm7hcz731zndas8bpk9gi09gdryy5ma-kapacitor-1.4.0...
/nix/store/yvgxgzdmsc970cym4nx1xl4kc7xdiiia-kapacitor-1.4.0-bin
```
