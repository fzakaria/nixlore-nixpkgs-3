From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.10 -> 1.4.15
Date: Thu, 15 Mar 2018 02:51:27 +0000
Message-ID: <37054.c373243500@nixpkgs.nixlore.dev>
In-Reply-To: <37054@nixpkgs.nixlore.dev>
References: <37054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37054#issuecomment-373243500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37054&attempt_id=2d302a5c-6131-4be1-8f79-470787cdd6b6)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 43%] Building CXX object aws-cpp-sdk-gamelift/CMakeFiles/aws-cpp-sdk-gamelift.dir/source/model/UpdateAliasResult.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/ImportImageRequest.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-glue/CMakeFiles/aws-cpp-sdk-glue.dir/source/model/CreateGrokClassifierRequest.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-gamelift/CMakeFiles/aws-cpp-sdk-gamelift.dir/source/model/UpdateBuildRequest.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-glue/CMakeFiles/aws-cpp-sdk-glue.dir/source/model/CreateJobRequest.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/ImportImageResponse.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-gamelift/CMakeFiles/aws-cpp-sdk-gamelift.dir/source/model/UpdateBuildResult.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-glue/CMakeFiles/aws-cpp-sdk-glue.dir/source/model/CreateJobResult.cpp.o
building of ‘/nix/store/x1pq1akimq55vd4ph82hz6hm1qxncwzp-aws-sdk-cpp-1.4.15.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/x1pq1akimq55vd4ph82hz6hm1qxncwzp-aws-sdk-cpp-1.4.15.drv’ failed
```
