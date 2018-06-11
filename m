From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.2.0 -> 1.2.4
Date: Mon, 11 Jun 2018 16:40:57 +0000
Message-ID: <41842.c396307303@nixpkgs.nixlore.dev>
In-Reply-To: <41842@nixpkgs.nixlore.dev>
References: <41842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41842#issuecomment-396307303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41842&attempt_id=c06114be-9ba8-4345-b0ed-698cdba9b853)

Attempted: packer

Partial log (click to expand)
```
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/github.com/posener/complete/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/github.com/ChrisTrenkamp/goxpath/coverage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash -e"
/nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4/share/go/src/github.com/hashicorp/packer/contrib/azure-setup.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/h76xmk8l0ywd88vih2snbc96vrsfar44-packer-1.2.4...
/nix/store/yzi54farwvcyzisg3vagb4n7dss7a6yd-packer-1.2.4-bin
```
