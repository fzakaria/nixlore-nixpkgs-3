From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: make hass cloud integration work
Date: Mon, 16 Apr 2018 06:02:10 +0000
Message-ID: <38653.c381488615@nixpkgs.nixlore.dev>
In-Reply-To: <38653@nixpkgs.nixlore.dev>
References: <38653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38653#issuecomment-381488615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38653&attempt_id=b3c37d7d-a039-4953-ab74-a273366dda1e)

Attempted: python2.pkgs.envs, python3.pkgs.envs

Partial log (click to expand)
```
test_tuple_invalid (envs.tests.EnvTestCase) ... ok
test_tuple_valid (envs.tests.EnvTestCase) ... ok
test_wrong_var_type (envs.tests.EnvTestCase) ... ok

----------------------------------------------------------------------
Ran 18 tests in 0.016s

OK
/nix/store/042li0gv31bkpfkcdwin8hc1pziap63q-python2.7-envs-1.2.4
/nix/store/f2xb0i06mr5v7xpcjmb6mknwz4lcfqw3-python3.6-envs-1.2.4
```
