From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniguruma: 6.7.1 -> 6.8.2
Date: Fri, 20 Apr 2018 08:51:29 +0000
Message-ID: <39207.c383030667@nixpkgs.nixlore.dev>
In-Reply-To: <39207@nixpkgs.nixlore.dev>
References: <39207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39207#issuecomment-383030667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39207&attempt_id=b26f1141-741f-4b89-892b-895fade4b5bf)

Attempted: oniguruma

Partial log (click to expand)
```
100  630k  100  630k    0     0   231k      0  0:00:02  0:00:02 --:--:--  438k
unpacking source archive /private/tmp/nix-build-source.drv-0/v6.8.2.tar.gz
building '/nix/store/78377rd7i5x63gyzz970cxp2igvf4g9d-onig-6.8.2.drv'...
unpacking sources
unpacking source archive /nix/store/p2k9gfpkfq110kpmm82wj0alybqlfhxs-source
source root is source
patching sources
substitute(): ERROR: file 'cmake/dist.cmake' does not exist
builder for '/nix/store/78377rd7i5x63gyzz970cxp2igvf4g9d-onig-6.8.2.drv' failed with exit code 1
error: build of '/nix/store/78377rd7i5x63gyzz970cxp2igvf4g9d-onig-6.8.2.drv' failed
```
