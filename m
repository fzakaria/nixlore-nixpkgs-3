From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govc: init at 0.16.0
Date: Fri, 16 Feb 2018 20:57:11 +0000
Message-ID: <35051.c366355949@nixpkgs.nixlore.dev>
In-Reply-To: <35051@nixpkgs.nixlore.dev>
References: <35051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35051#issuecomment-366355949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35051&attempt_id=9a136b2d-f9d7-47d7-8e60-e217bf6586f1)

Partial log (click to expand)
```
/nix/store/c6n9awimzjwmar4ab337yvqlwlhy8vda-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/debug-xmlformat.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash -e"
/nix/store/c6n9awimzjwmar4ab337yvqlwlhy8vda-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/license.sh: interpreter directive changed from "/bin/bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/c6n9awimzjwmar4ab337yvqlwlhy8vda-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/vcsa/assign-licenses.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash -e"
/nix/store/c6n9awimzjwmar4ab337yvqlwlhy8vda-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/vcsa/create-cluster.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash -e"
/nix/store/c6n9awimzjwmar4ab337yvqlwlhy8vda-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/vcsa/create-esxi-vm.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash -e"
/nix/store/c6n9awimzjwmar4ab337yvqlwlhy8vda-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/vcsa/create-vcsa-vm.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash -e"
/nix/store/c6n9awimzjwmar4ab337yvqlwlhy8vda-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/wireshark-esx.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash -e"
/nix/store/c6n9awimzjwmar4ab337yvqlwlhy8vda-govc-0.16.0/share/go/src/github.com/vmware/govmomi/scripts/wireshark-vcsa.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash -e"
/nix/store/c6n9awimzjwmar4ab337yvqlwlhy8vda-govc-0.16.0/share/go/src/github.com/vmware/govmomi/toolbox/toolbox-test.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash -e"
/nix/store/v11y27wbifzpdsr55h81m7d7fm669rbb-govc-0.16.0-bin
```
