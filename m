From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grpcio-tools: init at 1.13.0
Date: Tue, 03 Jul 2018 20:54:58 +0000
Message-ID: <42939.c402289165@nixpkgs.nixlore.dev>
In-Reply-To: <42939@nixpkgs.nixlore.dev>
References: <42939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42939#issuecomment-402289165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42939&attempt_id=410d7b73-5b90-44f1-bd22-a522b0a73c1b)

Attempted: python2.pkgs.grpcio-tools, python3.pkgs.grpcio-tools

Partial log (click to expand)
```
writing manifest file 'grpcio_tools.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-aarch64-3.6/grpc_tools/_protoc_compiler.cpython-36m-aarch64-linux-gnu.so -> grpc_tools

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/2h9wpkl4jss3hh1d516fjrmd2ph6yvry-python2.7-grpcio-tools-1.13.0
/nix/store/7hl2y4rij2frsq3imnjizgph2frvr9s8-python3.6-grpcio-tools-1.13.0
```
