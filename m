From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heapster: fix build
Date: Sun, 18 Mar 2018 09:40:38 +0000
Message-ID: <37270.c373984686@nixpkgs.nixlore.dev>
In-Reply-To: <37270@nixpkgs.nixlore.dev>
References: <37270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37270#issuecomment-373984686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37270&attempt_id=85927158-4571-43da-ae63-5fe1dcbed641)

Attempted: heapster

Partial log (click to expand)
```
/nix/store/9asb3svvpyb8qy66agxz3pb1wyf8pk67-heapster-3057a2c/share/go/src/k8s.io/heapster/grafana/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/9asb3svvpyb8qy66agxz3pb1wyf8pk67-heapster-3057a2c/share/go/src/k8s.io/heapster/influxdb/start: interpreter directive changed from " /bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/9asb3svvpyb8qy66agxz3pb1wyf8pk67-heapster-3057a2c/share/go/src/k8s.io/heapster/influxdb/build.sh: interpreter directive changed from " /bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/9asb3svvpyb8qy66agxz3pb1wyf8pk67-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/run_vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/9asb3svvpyb8qy66agxz3pb1wyf8pk67-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/check_generate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/9asb3svvpyb8qy66agxz3pb1wyf8pk67-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/check_boilerplate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/9asb3svvpyb8qy66agxz3pb1wyf8pk67-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/run_extpoints.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/9asb3svvpyb8qy66agxz3pb1wyf8pk67-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/check_gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/9asb3svvpyb8qy66agxz3pb1wyf8pk67-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/coverage.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/z5d7spgjyarznjh72r02gzafffpj8n0q-heapster-3057a2c-bin
```
