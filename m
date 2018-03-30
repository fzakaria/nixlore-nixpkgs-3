From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.root_numpy: fix build
Date: Fri, 30 Mar 2018 19:06:49 +0000
Message-ID: <38142.c377598681@nixpkgs.nixlore.dev>
In-Reply-To: <38142@nixpkgs.nixlore.dev>
References: <38142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38142#issuecomment-377598681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38142&attempt_id=99127954-f2a4-492d-bd0d-b68b4e2b0f70)

Attempted: python.pkgs.root_numpy

Partial log (click to expand)
```
root_numpy.tests.test_utils.test_stack ... ok
root_numpy.tests.test_utils.test_dup_idx ... ok
root_numpy.tests.test_utils.test_stretch ... ok
root_numpy.tests.test_utils.test_blockwise_inner_join ... ok

----------------------------------------------------------------------
Ran 227 tests in 4.682s

OK
/nix/store/yqjmzhxw8cr6zgbmb5zklmkbmcg8a078-python2.7-root_numpy-4.7.3
```
