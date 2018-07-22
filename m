From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: 0.10.0 -> 0.11.2
Date: Sun, 22 Jul 2018 06:38:37 +0000
Message-ID: <43938.c406844861@nixpkgs.nixlore.dev>
In-Reply-To: <43938@nixpkgs.nixlore.dev>
References: <43938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43938#issuecomment-406844861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43938&attempt_id=272697d8-7e1f-453f-922b-4dd1d1a8a84e)

Attempted: pythonPackages.jsonnet, python3Packages.jsonnet

Partial log (click to expand)
```
copying build/lib.linux-x86_64-3.6/_jsonnet.cpython-36m-x86_64-linux-gnu.so ->
test_evaluate_file (python._jsonnet_test.JsonnetTests) ... ok
test_evaluate_snippet (python._jsonnet_test.JsonnetTests) ... ok

----------------------------------------------------------------------
Ran 2 tests in 0.105s

OK
/nix/store/qgi4wvv07zplip6i9kmj6z27dsldj7kp-python2.7-jsonnet-0.11.2
/nix/store/a39z6pfpmbm6rxqbkjxvfknpagqy4ndp-python3.6-jsonnet-0.11.2
```
