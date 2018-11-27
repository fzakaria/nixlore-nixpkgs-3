From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grpc, pythonPackges.grpcio, pythonPackages.grpcio-tools: update to 1.16.1
Date: Tue, 27 Nov 2018 15:57:57 +0000
Message-ID: <50672.c442111746@nixpkgs.nixlore.dev>
In-Reply-To: <50672@nixpkgs.nixlore.dev>
References: <50672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50672#issuecomment-442111746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50672&attempt_id=6a38225a-f440-474e-a28c-f228ea64b3cc)

Attempted: grpc, pythonPackages.grpcio, python3Packages.grpcio, pythonPackages.grpcio-tools, python3Packages.grpcio-tools, pythonPackages.protobuf, python3Packages.protobuf

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/psbg3nr8kc2p66bcggw2ay4hrzhiznbk-python3.7-grpcio-tools-1.16.1/lib
patching script interpreter paths in /nix/store/psbg3nr8kc2p66bcggw2ay4hrzhiznbk-python3.7-grpcio-tools-1.16.1
checking for references to /build in /nix/store/psbg3nr8kc2p66bcggw2ay4hrzhiznbk-python3.7-grpcio-tools-1.16.1...
/nix/store/3jyvd3khr5sgjz9jba61l100qfcqc73x-grpc-1.16.1
/nix/store/q70b9scljyx8gjp9vvv20snwc1d9lygg-python2.7-grpcio-1.16.1
/nix/store/lfx2hjl33ckl1ph2p412ivi9a2m5bmpz-python3.7-grpcio-1.16.1
/nix/store/sq2hdf0kk2xay1cr14av2f0874k2wjar-python2.7-grpcio-tools-1.16.1
/nix/store/psbg3nr8kc2p66bcggw2ay4hrzhiznbk-python3.7-grpcio-tools-1.16.1
/nix/store/p73z6wzy4wgc51iql8s68avk1xnpyl61-python2.7-protobuf-3.6.1
/nix/store/25lsdslj7i6a327cxifnzswfii46lmfr-python3.7-protobuf-3.6.1
```
