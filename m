From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-template: 0.18.1 -> 0.19.4
Date: Mon, 26 Feb 2018 02:10:22 +0000
Message-ID: <35601.c368370287@nixpkgs.nixlore.dev>
In-Reply-To: <35601@nixpkgs.nixlore.dev>
References: <35601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35601#issuecomment-368370287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35601&attempt_id=bf5d3213-6605-427c-a499-5d235b6e6305)

Partial log (click to expand)
```
/nix/store/jy0iwfsl8c6dfpam6iyhi20gak8y52n5-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/github.com/gocql/gocql/integration.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/jy0iwfsl8c6dfpam6iyhi20gak8y52n5-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash -e"
/nix/store/jy0iwfsl8c6dfpam6iyhi20gak8y52n5-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/github.com/lib/pq/.travis.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/jy0iwfsl8c6dfpam6iyhi20gak8y52n5-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/jy0iwfsl8c6dfpam6iyhi20gak8y52n5-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/jy0iwfsl8c6dfpam6iyhi20gak8y52n5-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/google.golang.org/genproto/regen.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/jy0iwfsl8c6dfpam6iyhi20gak8y52n5-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/jy0iwfsl8c6dfpam6iyhi20gak8y52n5-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/jy0iwfsl8c6dfpam6iyhi20gak8y52n5-consul-template-0.19.4...
/nix/store/5pqy6bw0f3d7ilwxy298rcicl4jx7vcg-consul-template-0.19.4-bin
```
