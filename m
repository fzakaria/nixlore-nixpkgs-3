From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.django_modelcluster: 4.4 -> 5.0
Date: Tue, 20 Aug 2019 19:43:40 +0000
Message-ID: <67054.r277397265@nixpkgs.nixlore.dev>
In-Reply-To: <67054@nixpkgs.nixlore.dev>
References: <67054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67054#pullrequestreview-277397265
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like they dropped support for python2 with this. We should probably freeze python2 @ 4.4

```
  ERROR: django-modelcluster requires Python '>=3.5' but the running Python is 2.7.16
cannot build derivation '/nix/store/w9c52mwr5hqadn7b22p1z2sw4wmf14xr-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/w9c52mwr5hqadn7b22p1z2sw4wmf14xr-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67054
1 package failed to build:
python27Packages.django_modelcluster

1 package were build:
python37Packages.django_modelcluster
```
