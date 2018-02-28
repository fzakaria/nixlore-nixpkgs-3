From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 2.4.0 -> 2.4.1
Date: Wed, 28 Feb 2018 17:54:06 +0000
Message-ID: <36050.c369324879@nixpkgs.nixlore.dev>
In-Reply-To: <36050@nixpkgs.nixlore.dev>
References: <36050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36050#issuecomment-369324879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36050&attempt_id=49fcf93e-0084-4638-ab53-846a64276c7c)

Partial log (click to expand)
```
/nix/store/b4dv3gdwr9shfp78dfimls7kpgqhxlz2-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/b4dv3gdwr9shfp78dfimls7kpgqhxlz2-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/b4dv3gdwr9shfp78dfimls7kpgqhxlz2-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/github.com/kr/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/b4dv3gdwr9shfp78dfimls7kpgqhxlz2-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/b4dv3gdwr9shfp78dfimls7kpgqhxlz2-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/b4dv3gdwr9shfp78dfimls7kpgqhxlz2-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/google.golang.org/genproto/regen.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/b4dv3gdwr9shfp78dfimls7kpgqhxlz2-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/b4dv3gdwr9shfp78dfimls7kpgqhxlz2-teleport-2.4.1/share/go/src/github.com/gravitational/teleport/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/b4dv3gdwr9shfp78dfimls7kpgqhxlz2-teleport-2.4.1...
/nix/store/06kqhnz4idx870xmvg313qcym6mx31dc-teleport-2.4.1-bin
```
