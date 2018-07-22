From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: 0.10.0 -> 0.11.2
Date: Sun, 22 Jul 2018 06:37:07 +0000
Message-ID: <43938.c406844814@nixpkgs.nixlore.dev>
In-Reply-To: <43938@nixpkgs.nixlore.dev>
References: <43938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43938#issuecomment-406844814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43938&attempt_id=5d3f2eb3-e617-4040-a80b-1c62fefaadde)

Attempted: pythonPackages.jsonnet, python3Packages.jsonnet

Partial log (click to expand)
```
copying build/lib.macosx-10.6-x86_64-3.6/_jsonnet.cpython-36m-darwin.so ->
test_evaluate_file (python._jsonnet_test.JsonnetTests) ... ok
test_evaluate_snippet (python._jsonnet_test.JsonnetTests) ... ok

----------------------------------------------------------------------
Ran 2 tests in 0.047s

OK
/nix/store/lahch925j2sic3rvh5a9p9wrriwav5ah-python2.7-jsonnet-0.11.2
/nix/store/ds9c15zdfx4vd35xx0sm9fa0jkvkqbph-python3.6-jsonnet-0.11.2
```
