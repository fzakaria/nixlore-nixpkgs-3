From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.osmnx: init at 0.8.2
Date: Mon, 08 Oct 2018 19:06:31 +0000
Message-ID: <46898.c427946261@nixpkgs.nixlore.dev>
In-Reply-To: <46898@nixpkgs.nixlore.dev>
References: <46898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46898#issuecomment-427946261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46898&attempt_id=92094ec7-b3a3-491b-a230-25f813d6130a)

Attempted: pythonPackages.osmnx

Partial log (click to expand)
```
/nix/store/bqivpznjpsl273sxhhlnqn6qhsihd4nb-python2.7-Fiona-1.7.13/lib/python2.7/site-packages/fiona/__init__.py:69: in <module>
    from fiona.collection import Collection, BytesCollection, vsi_path
/nix/store/bqivpznjpsl273sxhhlnqn6qhsihd4nb-python2.7-Fiona-1.7.13/lib/python2.7/site-packages/fiona/collection.py:8: in <module>
    from fiona import compat
E   ImportError: cannot import name compat
!!!!!!!!!!!!!!!!!!! Interrupted: 16 errors during collection !!!!!!!!!!!!!!!!!!!
=========================== 16 error in 1.16 seconds ===========================
builder for '/nix/store/vplg8rj4z1ynmdaalwhwsln18pskcx4r-python2.7-geopandas-0.4.0.drv' failed with exit code 2
cannot build derivation '/nix/store/4lr1dmslzyl6hcqb6filx9nq4j91lkc6-python2.7-osmnx-0.8.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4lr1dmslzyl6hcqb6filx9nq4j91lkc6-python2.7-osmnx-0.8.1.drv' failed
```
