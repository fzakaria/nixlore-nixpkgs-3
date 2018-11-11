From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Sun, 11 Nov 2018 03:28:23 +0000
Message-ID: <49676.c437640752@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437640752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49676&attempt_id=4787aa32-6467-43ce-b2e7-11ef61a6855e)

Attempted: pythonPackages.gin-config, python3Packages.gin-config

Partial log (click to expand)
```
Collecting six>=1.10.0 (from gin-config==0.1.1.2)
  Could not find a version that satisfies the requirement six>=1.10.0 (from gin-config==0.1.1.2) (from versions: )
No matching distribution found for six>=1.10.0 (from gin-config==0.1.1.2)
Processing ./gin_config-0.1.1.2-py3-none-any.whl
Collecting six>=1.10.0 (from gin-config==0.1.1.2)
  Could not find a version that satisfies the requirement six>=1.10.0 (from gin-config==0.1.1.2) (from versions: )
No matching distribution found for six>=1.10.0 (from gin-config==0.1.1.2)
builder for '/nix/store/k37dbba4014bn2mzan85zffr9i7ln66a-python2.7-gin-config-0.1.1.2.drv' failed with exit code 1
builder for '/nix/store/r9pzvks6ysggz6qqs37jg522p6v6arvz-python3.6-gin-config-0.1.1.2.drv' failed with exit code 1
error: build of '/nix/store/k37dbba4014bn2mzan85zffr9i7ln66a-python2.7-gin-config-0.1.1.2.drv', '/nix/store/r9pzvks6ysggz6qqs37jg522p6v6arvz-python3.6-gin-config-0.1.1.2.drv' failed
```
