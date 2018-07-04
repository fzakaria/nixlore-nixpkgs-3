From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.70 -> 1.4.78
Date: Wed, 04 Jul 2018 23:50:14 +0000
Message-ID: <43053.c402573030@nixpkgs.nixlore.dev>
In-Reply-To: <43053@nixpkgs.nixlore.dev>
References: <43053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43053#issuecomment-402573030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43053&attempt_id=e417f88a-5b00-4c02-9f2f-a7dcec93727e)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 60%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/VpnConnectionOptions.cpp.o
[ 60%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/VpnConnectionOptionsSpecification.cpp.o
[ 60%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/VpnConnection.cpp.o
[ 60%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/VpcTenancy.cpp.o
[ 60%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/VpcState.cpp.o
[ 60%] Linking CXX shared library libaws-cpp-sdk-ec2.so
[ 60%] Built target aws-cpp-sdk-ec2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/r61yh89pyj8yri4gqrdvyyxmfnfxvbap-aws-sdk-cpp-1.4.78.drv' failed with exit code 2
error: build of '/nix/store/r61yh89pyj8yri4gqrdvyyxmfnfxvbap-aws-sdk-cpp-1.4.78.drv' failed
```
