From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heapster: fix build
Date: Sun, 18 Mar 2018 01:25:39 +0000
Message-ID: <37270.c373965569@nixpkgs.nixlore.dev>
In-Reply-To: <37270@nixpkgs.nixlore.dev>
References: <37270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37270#issuecomment-373965569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37270&attempt_id=da63b80e-1fd3-4d5f-8879-dd95e78cdd68)

Attempted: heapster

Partial log (click to expand)
```
/nix/store/b4x1b4cqf327z4c2yyyfp57pc5ihg1j5-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/coverage.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/b4x1b4cqf327z4c2yyyfp57pc5ihg1j5-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/run_vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/b4x1b4cqf327z4c2yyyfp57pc5ihg1j5-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/check_generate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/b4x1b4cqf327z4c2yyyfp57pc5ihg1j5-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/check_boilerplate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/b4x1b4cqf327z4c2yyyfp57pc5ihg1j5-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/check_gofmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/b4x1b4cqf327z4c2yyyfp57pc5ihg1j5-heapster-3057a2c/share/go/src/k8s.io/heapster/hooks/run_extpoints.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/b4x1b4cqf327z4c2yyyfp57pc5ihg1j5-heapster-3057a2c/share/go/src/k8s.io/heapster/influxdb/build.sh: interpreter directive changed from " /bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/b4x1b4cqf327z4c2yyyfp57pc5ihg1j5-heapster-3057a2c/share/go/src/k8s.io/heapster/influxdb/start: interpreter directive changed from " /bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/b4x1b4cqf327z4c2yyyfp57pc5ihg1j5-heapster-3057a2c...
/nix/store/3s6rmn8iiqzf865xnkd305n31k54cgvw-heapster-3057a2c-bin
```
