From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heapster: fix build
Date: Sun, 18 Mar 2018 09:41:05 +0000
Message-ID: <37270.c373984712@nixpkgs.nixlore.dev>
In-Reply-To: <37270@nixpkgs.nixlore.dev>
References: <37270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37270#issuecomment-373984712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37270&attempt_id=f1800300-a749-4c08-bd49-9999a6575e99)

Attempted: heapster

Partial log (click to expand)
```
/nix/store/jprnqifnbhpza1k8syh92blk3v183wm4-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/check_gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/jprnqifnbhpza1k8syh92blk3v183wm4-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/coverage.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/jprnqifnbhpza1k8syh92blk3v183wm4-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/run_extpoints.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/jprnqifnbhpza1k8syh92blk3v183wm4-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/run_vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/jprnqifnbhpza1k8syh92blk3v183wm4-heapster-3057a2c/share/go/src/k8s.io/heapster/influxdb/build.sh: interpreter directive changed from " /bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/jprnqifnbhpza1k8syh92blk3v183wm4-heapster-3057a2c/share/go/src/k8s.io/heapster/influxdb/start: interpreter directive changed from " /bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/jprnqifnbhpza1k8syh92blk3v183wm4-heapster-3057a2c/share/go/src/k8s.io/heapster/integration/.jenkins.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/jprnqifnbhpza1k8syh92blk3v183wm4-heapster-3057a2c/share/go/src/k8s.io/heapster/riemann/build.sh: interpreter directive changed from " /bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/jprnqifnbhpza1k8syh92blk3v183wm4-heapster-3057a2c...
/nix/store/qkjwz1dx0xx5i9ai511sq14d86p6gz7f-heapster-3057a2c-bin
```
