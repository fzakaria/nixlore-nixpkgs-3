From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Sun, 11 Nov 2018 03:28:13 +0000
Message-ID: <49676.c437640744@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437640744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49676&attempt_id=7ea71545-3b4a-43da-b95a-c43b24e21483)

Attempted: pythonPackages.gin-config, python3Packages.gin-config

Partial log (click to expand)
```
Collecting enum34>=1.1.6 (from gin-config==0.1.1.2)
  Could not find a version that satisfies the requirement enum34>=1.1.6 (from gin-config==0.1.1.2) (from versions: )
No matching distribution found for enum34>=1.1.6 (from gin-config==0.1.1.2)
Processing ./gin_config-0.1.1.2-py3-none-any.whl
builder for '/nix/store/iw3m95lv5k0zhwbh1sqqfifmhyvyr2gi-python2.7-gin-config-0.1.1.2.drv' failed with exit code 1
Collecting six>=1.10.0 (from gin-config==0.1.1.2)
  Could not find a version that satisfies the requirement six>=1.10.0 (from gin-config==0.1.1.2) (from versions: )
No matching distribution found for six>=1.10.0 (from gin-config==0.1.1.2)
builder for '/nix/store/4xrf5xmxcwhngkmcbriy4p0nvbrl95wa-python3.6-gin-config-0.1.1.2.drv' failed with exit code 1
error: build of '/nix/store/4xrf5xmxcwhngkmcbriy4p0nvbrl95wa-python3.6-gin-config-0.1.1.2.drv', '/nix/store/iw3m95lv5k0zhwbh1sqqfifmhyvyr2gi-python2.7-gin-config-0.1.1.2.drv' failed
```
