From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.2.0 -> 1.2.4
Date: Mon, 11 Jun 2018 16:47:49 +0000
Message-ID: <41842.c396309286@nixpkgs.nixlore.dev>
In-Reply-To: <41842@nixpkgs.nixlore.dev>
References: <41842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41842#issuecomment-396309286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41842&attempt_id=004885bf-c0d4-4fd6-b908-0e2e2d3cdee9)

Attempted: packer

Partial log (click to expand)
```
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/dist.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/gofmtcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/vagrant-freebsd-priv-config.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/vagrant-freebsd-unpriv-bootstrap.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/vagrant-linux-priv-config.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/vagrant-linux-priv-go.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/vagrant-linux-unpriv-bootstrap.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4/share/go/src/github.com/hashicorp/packer/test/fixtures/provisioner-shell/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/803gq4656rhf8igahmw35pdk5nczpbfy-packer-1.2.4...
/nix/store/yg4s0bcacc0wairpz268wngij4aqa5c4-packer-1.2.4-bin
```
