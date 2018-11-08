From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Thu, 08 Nov 2018 14:23:47 +0000
Message-ID: <49676.c437010417@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437010417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49676&attempt_id=18eb1484-c43c-4778-8298-ac8bc32eec82)

Attempted: python3Packages.gin-config

The following builds were skipped because they don't evaluate on x86_64-darwin: pythonPackages.gin-config

Partial log (click to expand)
```
writing gin_config.egg-info/PKG-INFO
writing dependency_links to gin_config.egg-info/dependency_links.txt
writing requirements to gin_config.egg-info/requires.txt
writing top-level names to gin_config.egg-info/top_level.txt
reading manifest file 'gin_config.egg-info/SOURCES.txt'
writing manifest file 'gin_config.egg-info/SOURCES.txt'
running build_ext
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: line 1304: 94257 Illegal instruction: 4  /nix/store/0mha803yql9q7b6h93m8940z3sjbhiy8-python3-3.6.6/bin/python3.6m nix_run_setup test
builder for '/nix/store/95gqgp4685jjh5fnwihrzaq8yghdkvww-python3.6-gin-config-0.1.1.2.drv' failed with exit code 132
error: build of '/nix/store/95gqgp4685jjh5fnwihrzaq8yghdkvww-python3.6-gin-config-0.1.1.2.drv' failed
```
