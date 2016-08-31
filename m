From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[WIP]_Replace_npm2nix_generated_package_set_by_?= =?utf-8?q?a_node2nix_generated_package=E2=80=A6?=
Date: Wed, 31 Aug 2016 12:52:12 +0000
Message-ID: <18151.c243753889@nixpkgs.nixlore.dev>
In-Reply-To: <18151@nixpkgs.nixlore.dev>
References: <18151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18151#issuecomment-243753889
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a reminder: if you want to test the regeneration of the packages, you should install the development version of node2nix as it has not yet been officially released:

https://github.com/svanderburg/node2nix/tree/fetchgit_fix

deploy it as follows:

``` bash
$ nix-env -f release.nix -iA package.x86_64-linux
```
