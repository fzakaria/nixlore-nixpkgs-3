From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.beaker: 1.8.0 -> 1.10.0
Date: Sun, 18 Nov 2018 01:12:21 +0000
Message-ID: <50537.c439659778@nixpkgs.nixlore.dev>
In-Reply-To: <50537@nixpkgs.nixlore.dev>
References: <50537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50537#issuecomment-439659778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50537&attempt_id=57c364fd-4c09-44ec-abf8-e183f8316b53)

Attempted: python27Packages.beaker, python27Packages.pyramid_beaker, python36Packages.beaker, python36Packages.pyramid_beaker

The following builds were skipped because they don't evaluate on x86_64-linux: pyload

Partial log (click to expand)
```
collected 36 items / 1 deselected

pyramid_beaker/tests.py ...................................              [100%]

=================== 35 passed, 1 deselected in 0.36 seconds ====================
pytestcachePhase
/nix/store/mcv9v8hy1lnapcfx427ig92303qdrbk8-python2.7-Beaker-1.10.0
/nix/store/900ci9vq63j9kcq2870dhs9ssavhf4ai-python2.7-pyramid_beaker-0.8
/nix/store/krpkn3v1rqmygzvnpf1rifkld32g9vqj-python3.6-Beaker-1.10.0
/nix/store/lz5fibrmrz3yn2yr17a181hhrpsj0830-python3.6-pyramid_beaker-0.8
```
