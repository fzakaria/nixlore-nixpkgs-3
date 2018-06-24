From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.65 -> 1.4.70
Date: Sun, 24 Jun 2018 14:13:42 +0000
Message-ID: <42522.c399759676@nixpkgs.nixlore.dev>
In-Reply-To: <42522@nixpkgs.nixlore.dev>
References: <42522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42522#issuecomment-399759676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42522&attempt_id=8c3a398b-51e9-4541-9b26-b6c3a7dbe096)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[100%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/VpnStaticRouteSource.cpp.o
[100%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/VpcState.cpp.o
[100%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/VolumeStatusDetails.cpp.o
[100%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/VpcPeeringConnectionOptionsDescription.cpp.o
[100%] Linking CXX executable aws-cpp-sdk-transfer-tests
[100%] Built target aws-cpp-sdk-transfer-tests
[100%] Linking CXX executable aws-cpp-sdk-sqs-integration-tests
[100%] Built target aws-cpp-sdk-sqs-integration-tests
building of '/nix/store/5czzzxs375gqijlarlsy5zz77x7425sy-aws-sdk-cpp-1.4.70.drv' timed out after 3600 seconds
error: build of '/nix/store/5czzzxs375gqijlarlsy5zz77x7425sy-aws-sdk-cpp-1.4.70.drv' failed
```
