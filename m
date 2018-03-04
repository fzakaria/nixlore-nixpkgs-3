From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 0.6.2 -> 0.7.1
Date: Sun, 04 Mar 2018 06:26:30 +0000
Message-ID: <35923.c370205571@nixpkgs.nixlore.dev>
In-Reply-To: <35923@nixpkgs.nixlore.dev>
References: <35923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35923#issuecomment-370205571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35923&attempt_id=8deb6345-ff78-436d-8365-c6403fd9aea8)

Partial log (click to expand)
```
/nix/store/2mlchrrbi12y6syxw1fpphnrn69b9kyv-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/2mlchrrbi12y6syxw1fpphnrn69b9kyv-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/2mlchrrbi12y6syxw1fpphnrn69b9kyv-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/github.com/ulikunitz/xz/make-docs: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/2mlchrrbi12y6syxw1fpphnrn69b9kyv-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/2mlchrrbi12y6syxw1fpphnrn69b9kyv-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/2mlchrrbi12y6syxw1fpphnrn69b9kyv-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/2mlchrrbi12y6syxw1fpphnrn69b9kyv-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/2mlchrrbi12y6syxw1fpphnrn69b9kyv-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/website/scripts/deploy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/2mlchrrbi12y6syxw1fpphnrn69b9kyv-nomad-0.7.1...
/nix/store/w53sdvnkzskyic0rp710ffpj3yaqrvyd-nomad-0.7.1-bin
```
