From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: add the version component to terraform provider paths
Date: Tue, 06 Feb 2018 19:59:57 +0000
Message-ID: <34497.c363546669@nixpkgs.nixlore.dev>
In-Reply-To: <34497@nixpkgs.nixlore.dev>
References: <34497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34497#issuecomment-363546669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34497&attempt_id=none)

Partial log (click to expand)
```
/nix/store/6h6va7h33q9hvcg9b4w6z75b4dcrv3hj-terraform-provider-vsphere-1.1.1/share/go/src/github.com/terraform-providers/terraform-provider-vsphere/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/6h6va7h33q9hvcg9b4w6z75b4dcrv3hj-terraform-provider-vsphere-1.1.1/share/go/src/github.com/terraform-providers/terraform-provider-vsphere/vendor/google.golang.org/grpc/install-protobuf.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/6h6va7h33q9hvcg9b4w6z75b4dcrv3hj-terraform-provider-vsphere-1.1.1/share/go/src/github.com/terraform-providers/terraform-provider-vsphere/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/6h6va7h33q9hvcg9b4w6z75b4dcrv3hj-terraform-provider-vsphere-1.1.1/share/go/src/github.com/terraform-providers/terraform-provider-vsphere/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-terraform-provider-vsphere-1.1.1.drv-0 in /nix/store/6h6va7h33q9hvcg9b4w6z75b4dcrv3hj-terraform-provider-vsphere-1.1.1...
building path(s) ‘/nix/store/cwdmzz96xgdjrgc5j95pxv1zq1a84hlr-tf-plugin-env’
Use of uninitialized value $path in -e at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahxdzl-builder.pl line 172.
created 73 symlinks in user environment
building path(s) ‘/nix/store/ixmz361hklgzsnb36dksn15v8rwaijhz-terraform-0.11.3-with-plugins’
/nix/store/ixmz361hklgzsnb36dksn15v8rwaijhz-terraform-0.11.3-with-plugins
```
