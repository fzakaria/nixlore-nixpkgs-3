From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govc: init at 0.16.0
Date: Fri, 16 Feb 2018 20:57:37 +0000
Message-ID: <35051.c366356041@nixpkgs.nixlore.dev>
In-Reply-To: <35051@nixpkgs.nixlore.dev>
References: <35051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35051#issuecomment-366356041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35051&attempt_id=fcfed4cb-147f-4cee-85b2-2726e138f2b5)

Partial log (click to expand)
```
/nix/store/nc6r4jjb7l7szl522wxqvnl5fx10d2y8-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/license.sh: interpreter directive changed from "/bin/bash" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash"
/nix/store/nc6r4jjb7l7szl522wxqvnl5fx10d2y8-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/vcsa/assign-licenses.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash -e"
/nix/store/nc6r4jjb7l7szl522wxqvnl5fx10d2y8-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/vcsa/create-cluster.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash -e"
/nix/store/nc6r4jjb7l7szl522wxqvnl5fx10d2y8-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/vcsa/create-esxi-vm.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash -e"
/nix/store/nc6r4jjb7l7szl522wxqvnl5fx10d2y8-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/vcsa/create-vcsa-vm.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash -e"
/nix/store/nc6r4jjb7l7szl522wxqvnl5fx10d2y8-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/wireshark-esx.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash -e"
/nix/store/nc6r4jjb7l7szl522wxqvnl5fx10d2y8-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/wireshark-vcsa.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash -e"
/nix/store/nc6r4jjb7l7szl522wxqvnl5fx10d2y8-govc-0.16.0/share/go/src/github.com/vmware/govmomi/toolbox/toolbox-test.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash -e"
checking for references to /build in /nix/store/nc6r4jjb7l7szl522wxqvnl5fx10d2y8-govc-0.16.0...
/nix/store/gp45ss2nxqh1xrv483mjl9kvkv2qkn09-govc-0.16.0-bin
```
