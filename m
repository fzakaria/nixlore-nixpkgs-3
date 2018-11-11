From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Sun, 11 Nov 2018 03:28:07 +0000
Message-ID: <49676.c437640736@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437640736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49676&attempt_id=3d9e7018-2db5-4347-9745-fb3015681d1b)

Attempted: pythonPackages.gin-config, python3Packages.gin-config

Partial log (click to expand)
```
adding 'gin_config-0.1.1.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
installing
/build/gin-config-0.1.1.2/dist /build/gin-config-0.1.1.2
Processing ./gin_config-0.1.1.2-py3-none-any.whl
Collecting six>=1.10.0 (from gin-config==0.1.1.2)
  Could not find a version that satisfies the requirement six>=1.10.0 (from gin-config==0.1.1.2) (from versions: )
No matching distribution found for six>=1.10.0 (from gin-config==0.1.1.2)
builder for '/nix/store/hd5zykp5kcn33qy8m6bc2s33cg0xp873-python3.6-gin-config-0.1.1.2.drv' failed with exit code 1
error: build of '/nix/store/7a33wihqbl7f52788yiifilhr10h8xs8-python2.7-gin-config-0.1.1.2.drv', '/nix/store/hd5zykp5kcn33qy8m6bc2s33cg0xp873-python3.6-gin-config-0.1.1.2.drv' failed
```
