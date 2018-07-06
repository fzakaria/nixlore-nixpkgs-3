From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauge: 0.9.7 -> 1.0.0
Date: Fri, 06 Jul 2018 10:08:21 +0000
Message-ID: <43107.c402990853@nixpkgs.nixlore.dev>
In-Reply-To: <43107@nixpkgs.nixlore.dev>
References: <43107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43107#issuecomment-402990853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43107&attempt_id=9b9b325a-47b0-4e89-9eb9-2e113cea2c0c)

Attempted: gauge

Partial log (click to expand)
```
/nix/store/frf6qrd574w96rca1yygcpskwd6nnr6y-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/build/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/frf6qrd574w96rca1yygcpskwd6nnr6y-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/build/publish_nightly_to_bintray.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/frf6qrd574w96rca1yygcpskwd6nnr6y-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/build/mkdeb.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/frf6qrd574w96rca1yygcpskwd6nnr6y-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/build/mkrpm.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/frf6qrd574w96rca1yygcpskwd6nnr6y-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/frf6qrd574w96rca1yygcpskwd6nnr6y-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/frf6qrd574w96rca1yygcpskwd6nnr6y-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/frf6qrd574w96rca1yygcpskwd6nnr6y-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/frf6qrd574w96rca1yygcpskwd6nnr6y-gauge-1.0.0...
/nix/store/rr9x1fwf8xjggkq91j9sjvmrdfqn9br9-gauge-1.0.0-bin
```
