From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govc: init at 0.16.0
Date: Fri, 16 Feb 2018 20:56:56 +0000
Message-ID: <35051.c366355905@nixpkgs.nixlore.dev>
In-Reply-To: <35051@nixpkgs.nixlore.dev>
References: <35051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35051#issuecomment-366355905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35051&attempt_id=9b1222b7-17bf-42ca-90dd-90c223f79460)

Partial log (click to expand)
```
/nix/store/w91017hh3ngri8imra1yxvmbk22qzjy1-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/debug-xmlformat.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash -e"
/nix/store/w91017hh3ngri8imra1yxvmbk22qzjy1-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/wireshark-esx.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash -e"
/nix/store/w91017hh3ngri8imra1yxvmbk22qzjy1-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/vcsa/create-esxi-vm.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash -e"
/nix/store/w91017hh3ngri8imra1yxvmbk22qzjy1-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/vcsa/assign-licenses.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash -e"
/nix/store/w91017hh3ngri8imra1yxvmbk22qzjy1-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/vcsa/create-cluster.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash -e"
/nix/store/w91017hh3ngri8imra1yxvmbk22qzjy1-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/vcsa/create-vcsa-vm.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash -e"
/nix/store/w91017hh3ngri8imra1yxvmbk22qzjy1-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/wireshark-vcsa.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash -e"
/nix/store/w91017hh3ngri8imra1yxvmbk22qzjy1-govc-0.16.0/share/go/src/github.com/vmware/govmomi/toolbox/toolbox-test.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash -e"
checking for references to /tmp/nix-build-govc-0.16.0.drv-0 in /nix/store/w91017hh3ngri8imra1yxvmbk22qzjy1-govc-0.16.0...
/nix/store/abcmcxa8y05gzmjwjpl01qppnsw6az0i-govc-0.16.0-bin
```
