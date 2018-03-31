From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdcss: 1.4.1 -> 1.4.2
Date: Sat, 31 Mar 2018 14:20:58 +0000
Message-ID: <38206.c377696314@nixpkgs.nixlore.dev>
In-Reply-To: <38206@nixpkgs.nixlore.dev>
References: <38206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38206#issuecomment-377696314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38206&attempt_id=b503c2a1-2084-4c2f-9c61-8228c9fdec39)

Attempted: libdvdcss

Partial log (click to expand)
```
cannot build derivation '/nix/store/c790mljpy1r0sa90ixg1drixv40skdg6-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/nzjr98wz02qcgxq4wfjkl5pmx60bw8g8-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0l1wcy477q07sq3yibh5ax0cghbv7vaw-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/bf8kcsxzdnn0pp6cdk7277w49k91mdhx-CF-osx-10.10.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/pgv8b0604fqd8r2hk3bwj4yl05qf4ssk-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/lh6fysihljkw5rl0hgrbzqnji7gqbdyp-python-2.7.14.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/hv0licjzdx3jmdywdjd830vrydqbfgid-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/7mq5vk1ch577wx2vghdzjgrhccba0046-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nzd6pmf8qkfg3pxbrgqln69dyyarkzan-libdvdcss-1.4.2.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/nzd6pmf8qkfg3pxbrgqln69dyyarkzan-libdvdcss-1.4.2.drv' failed
```
