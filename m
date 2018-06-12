From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.2.0 -> 1.2.4
Date: Tue, 12 Jun 2018 06:20:49 +0000
Message-ID: <41875.c396478374@nixpkgs.nixlore.dev>
In-Reply-To: <41875@nixpkgs.nixlore.dev>
References: <41875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41875#issuecomment-396478374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41875&attempt_id=97361bb1-a077-4dfb-bf38-3df6b4db6a55)

Attempted: packer

Partial log (click to expand)
```
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/vagrant-freebsd-unpriv-bootstrap.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/dist.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/gofmtcheck.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/build.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/vagrant-linux-unpriv-bootstrap.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/scripts/vagrant-freebsd-priv-config.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/test/fixtures/provisioner-shell/script.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/contrib/azure-setup.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4...
/nix/store/yzi54farwvcyzisg3vagb4n7dss7a6yd-packer-1.2.4-bin
```
