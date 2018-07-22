From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: 0.10.0 -> 0.11.2
Date: Sun, 22 Jul 2018 06:38:52 +0000
Message-ID: <43938.c406844872@nixpkgs.nixlore.dev>
In-Reply-To: <43938@nixpkgs.nixlore.dev>
References: <43938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43938#issuecomment-406844872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43938&attempt_id=dfaa470f-1238-4545-a3f6-aa53ae860235)

Attempted: pythonPackages.jsonnet, python3Packages.jsonnet

Partial log (click to expand)
```
copying build/lib.linux-aarch64-3.6/_jsonnet.cpython-36m-aarch64-linux-gnu.so ->
test_evaluate_file (python._jsonnet_test.JsonnetTests) ... ok
test_evaluate_snippet (python._jsonnet_test.JsonnetTests) ... ok

----------------------------------------------------------------------
Ran 2 tests in 0.115s

OK
/nix/store/41xf40y66gra9qcb797fvgcajf08nc8p-python2.7-jsonnet-0.11.2
/nix/store/59zqjgxmcq764fi69pr2h78bzm84p572-python3.6-jsonnet-0.11.2
```
