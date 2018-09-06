From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.geopandas: 0.3.0 -> 0.4.0
Date: Thu, 06 Sep 2018 18:01:15 +0000
Message-ID: <46165.c419187344@nixpkgs.nixlore.dev>
In-Reply-To: <46165@nixpkgs.nixlore.dev>
References: <46165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46165#issuecomment-419187344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46165&attempt_id=9cb29abb-cf3e-4e71-8315-8248e99f32ed)

Attempted: python2.pkgs.geopandas, python3.pkgs.geopandas

Partial log (click to expand)
```
/nix/store/dlswl7xjvh3bsfydygqzi2n0f82p5d9p-python3-3.6.6/lib/python3.6/distutils/dist.py:261: UserWarning: Unknown distribution option: 'metadata_version'
  warnings.warn(msg)
/nix/store/dlswl7xjvh3bsfydygqzi2n0f82p5d9p-python3-3.6.6/lib/python3.6/distutils/dist.py:261: UserWarning: Unknown distribution option: 'requires_python'
  warnings.warn(msg)
/nix/store/dlswl7xjvh3bsfydygqzi2n0f82p5d9p-python3-3.6.6/lib/python3.6/distutils/dist.py:261: UserWarning: Unknown distribution option: 'requires_external'
  warnings.warn(msg)
error: command 'clang++' failed with exit status 1
builder for '/nix/store/s2icghsvwgzfq87211hf9vb663b12l6b-python3.6-Fiona-1.7.13.drv' failed with exit code 1
cannot build derivation '/nix/store/4kdxc7q3gl8krb8627m2jvmflx5kf1ww-python3.6-geopandas-0.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4kdxc7q3gl8krb8627m2jvmflx5kf1ww-python3.6-geopandas-0.4.0.drv', '/nix/store/yrcdwnihc6x9xmc436pgsn5dqcp698kh-python2.7-geopandas-0.4.0.drv' failed
```
