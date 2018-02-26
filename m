From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.0.6
Date: Mon, 26 Feb 2018 02:13:29 +0000
Message-ID: <35602.c368370689@nixpkgs.nixlore.dev>
In-Reply-To: <35602@nixpkgs.nixlore.dev>
References: <35602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35602#issuecomment-368370689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35602&attempt_id=2811e360-c210-4949-b9d0-68a32780ae45)

Partial log (click to expand)
```
/nix/store/dgb832gm0j5nx2kk3y28vassxl0i5sl2-consul-1.0.6/share/go/src/github.com/hashicorp/consul/terraform/openstack/scripts/server.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/dgb832gm0j5nx2kk3y28vassxl0i5sl2-consul-1.0.6/share/go/src/github.com/hashicorp/consul/terraform/openstack/scripts/service.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/dgb832gm0j5nx2kk3y28vassxl0i5sl2-consul-1.0.6/share/go/src/github.com/hashicorp/consul/terraform/shared/scripts/service.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/dgb832gm0j5nx2kk3y28vassxl0i5sl2-consul-1.0.6/share/go/src/github.com/hashicorp/consul/test/bin/cluster.bash: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/dgb832gm0j5nx2kk3y28vassxl0i5sl2-consul-1.0.6/share/go/src/github.com/hashicorp/consul/test/ca/generate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/dgb832gm0j5nx2kk3y28vassxl0i5sl2-consul-1.0.6/share/go/src/github.com/hashicorp/consul/test/hostname/generate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/dgb832gm0j5nx2kk3y28vassxl0i5sl2-consul-1.0.6/share/go/src/github.com/hashicorp/consul/ui/scripts/dist.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/dgb832gm0j5nx2kk3y28vassxl0i5sl2-consul-1.0.6/share/go/src/github.com/hashicorp/consul/website/scripts/deploy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/dgb832gm0j5nx2kk3y28vassxl0i5sl2-consul-1.0.6...
/nix/store/dv0q8ad6rnp5rg47mfcdwgqhqlh9bl19-consul-1.0.6-bin
```
