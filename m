From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 0.6.2 -> 0.7.1
Date: Sun, 04 Mar 2018 06:25:15 +0000
Message-ID: <35923.c370205530@nixpkgs.nixlore.dev>
In-Reply-To: <35923@nixpkgs.nixlore.dev>
References: <35923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35923#issuecomment-370205530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35923&attempt_id=69d0e62d-3f4a-4a9f-b854-a3656e04daf7)

Partial log (click to expand)
```
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/scripts/example_weave.bash: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/scripts/vagrant-linux-priv-ui.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/scripts/update_docker.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/scripts/travis-mac-priv.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/scripts/dist.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/scripts/vagrant-linux-priv-vault.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/scripts/vagrant-linux-priv-go.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/website/scripts/deploy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-nomad-0.7.1.drv-0 in /nix/store/71rspc8yg3yly2cgmdnhb8yzjsr4yhfh-nomad-0.7.1...
/nix/store/glm49diswdg3qi1vxpffqmdrzmkykvqj-nomad-0.7.1-bin
```
