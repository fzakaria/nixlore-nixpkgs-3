From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grpc, pythonPackges.grpcio, pythonPackages.grpcio-tools: update to 1.16.1
Date: Tue, 27 Nov 2018 15:54:46 +0000
Message-ID: <50672.c442110463@nixpkgs.nixlore.dev>
In-Reply-To: <50672@nixpkgs.nixlore.dev>
References: <50672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50672#issuecomment-442110463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50672&attempt_id=d3debc32-63ad-4ebf-b6a1-c779ab617b81)

Attempted: grpc, pythonPackages.grpcio, python3Packages.grpcio, pythonPackages.grpcio-tools, python3Packages.grpcio-tools, pythonPackages.protobuf, python3Packages.protobuf

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/mib89j4gc0j6cb5ry57v3642qf9m9w50-python3.7-grpcio-tools-1.16.1/lib
patching script interpreter paths in /nix/store/mib89j4gc0j6cb5ry57v3642qf9m9w50-python3.7-grpcio-tools-1.16.1
checking for references to /build in /nix/store/mib89j4gc0j6cb5ry57v3642qf9m9w50-python3.7-grpcio-tools-1.16.1...
/nix/store/ywinq40p0i8lb4j857i3pa7m4x2k22zi-grpc-1.16.1
/nix/store/gjmsjwhda1qv5jrqzqa330z4h7sbhm46-python2.7-grpcio-1.16.1
/nix/store/xslyblgy6wf6ys03bzqld2i2p9fsbvd5-python3.7-grpcio-1.16.1
/nix/store/bg89p4vqyxxy3lwff4rk2j037wh7hfxr-python2.7-grpcio-tools-1.16.1
/nix/store/mib89j4gc0j6cb5ry57v3642qf9m9w50-python3.7-grpcio-tools-1.16.1
/nix/store/6lnxinmqa4qq0zk7lwzbn8nqk4xa39bf-python2.7-protobuf-3.6.1
/nix/store/pr232w15imyv2srnghg0m4alxp6plss5-python3.7-protobuf-3.6.1
```
