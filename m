From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: 6_x -> 8_x
Date: Tue, 28 Aug 2018 10:17:24 +0000
Message-ID: <45700.c416530244@nixpkgs.nixlore.dev>
In-Reply-To: <45700@nixpkgs.nixlore.dev>
References: <45700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45700#issuecomment-416530244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45700&attempt_id=6a063800-13b5-4f41-bdea-2e62176766f4)

Attempted: azure-cli, create-cycle-app, fast-cli, imapnotify, lessc, meguca, npm2nix, python36Packages.jupyterhub, python36Packages.jupyterhub-ldapauthenticator, python36Packages.oauthenticator, quassel-webserver, shout, sloc, statsd, styx, triton, uchiwa, wring

The following builds were skipped because they don't evaluate on x86_64-darwin: altcoins.parity-ui, crashplansb, emojione, twemoji-color-font, twitterBootstrap

Partial log (click to expand)
```
find: '/nix/store/42alv8fgjjcj6ghv7fw2masfxvv9nh9b-meguca-unstable-2018-08-13': No such file or directory
find: '/nix/store/42alv8fgjjcj6ghv7fw2masfxvv9nh9b-meguca-unstable-2018-08-13': No such file or directory
find: '/nix/store/42alv8fgjjcj6ghv7fw2masfxvv9nh9b-meguca-unstable-2018-08-13': No such file or directory
find: '/nix/store/42alv8fgjjcj6ghv7fw2masfxvv9nh9b-meguca-unstable-2018-08-13': No such file or directory
find: '/nix/store/42alv8fgjjcj6ghv7fw2masfxvv9nh9b-meguca-unstable-2018-08-13': No such file or directory
find: '/nix/store/42alv8fgjjcj6ghv7fw2masfxvv9nh9b-meguca-unstable-2018-08-13': No such file or directory
find: '/nix/store/42alv8fgjjcj6ghv7fw2masfxvv9nh9b-meguca-unstable-2018-08-13': No such file or directory
find: '/nix/store/42alv8fgjjcj6ghv7fw2masfxvv9nh9b-meguca-unstable-2018-08-13': No such file or directory
find: '/nix/store/42alv8fgjjcj6ghv7fw2masfxvv9nh9b-meguca-unstable-2018-08-13': No such file or directory
error: build of '/nix/store/491znz45c9yg0rw25v6ya21q56nhaz60-node-fast-cli-1.0.0.drv', '/nix/store/fmsl6wqk0vvk39jdchhyn2dn0kycqm2l-node-statsd-0.8.0.drv', '/nix/store/hdmp78b4krsag4hv5sx5nqs7k60nr6f6-node-quassel-webserver-2.2.8.drv', '/nix/store/j8ixc37gvfwkbgbala2q196mgdzk7w7j-node-azure-cli-0.10.19.drv' failed
```
