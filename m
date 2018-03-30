From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isocodes: 3.74 -> 3.79
Date: Fri, 30 Mar 2018 02:58:29 +0000
Message-ID: <38090.c377432075@nixpkgs.nixlore.dev>
In-Reply-To: <38090@nixpkgs.nixlore.dev>
References: <38090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38090#issuecomment-377432075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38090&attempt_id=8e64f217-3643-4001-b2a0-c658288bb6b7)

Attempted: isocodes

Partial log (click to expand)
```
cannot build derivation '/nix/store/0l1wcy477q07sq3yibh5ax0cghbv7vaw-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/bf8kcsxzdnn0pp6cdk7277w49k91mdhx-CF-osx-10.10.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/pgv8b0604fqd8r2hk3bwj4yl05qf4ssk-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/lh6fysihljkw5rl0hgrbzqnji7gqbdyp-python-2.7.14.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/hv0licjzdx3jmdywdjd830vrydqbfgid-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/7mq5vk1ch577wx2vghdzjgrhccba0046-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jq1y49miypgx1ag7srsa4svg7y7q94ca-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/v48gd9j4vxgfslnss51qgdn8jsd8qgjn-python3-3.6.4.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/vmlqdr9xx0bmjzrf8krdi6z8gxv3jpr8-iso-codes-3.79.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vmlqdr9xx0bmjzrf8krdi6z8gxv3jpr8-iso-codes-3.79.drv' failed
```
