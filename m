From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.70 -> 1.4.78
Date: Thu, 05 Jul 2018 00:43:46 +0000
Message-ID: <43053.c402577040@nixpkgs.nixlore.dev>
In-Reply-To: <43053@nixpkgs.nixlore.dev>
References: <43053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43053#issuecomment-402577040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43053&attempt_id=3ca9fc60-0d0b-4bce-94d2-d77451b76377)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[  6%] Building CXX object aws-cpp-sdk-batch/CMakeFiles/aws-cpp-sdk-batch.dir/source/model/ContainerOverrides.cpp.o
[  6%] Building CXX object aws-cpp-sdk-batch/CMakeFiles/aws-cpp-sdk-batch.dir/source/model/ContainerProperties.cpp.o
[  6%] Building CXX object aws-cpp-sdk-batch/CMakeFiles/aws-cpp-sdk-batch.dir/source/model/ContainerSummary.cpp.o
[  6%] Building CXX object aws-cpp-sdk-batch/CMakeFiles/aws-cpp-sdk-batch.dir/source/model/CreateComputeEnvironmentRequest.cpp.o
[  6%] Building CXX object aws-cpp-sdk-batch/CMakeFiles/aws-cpp-sdk-batch.dir/source/model/CreateComputeEnvironmentResult.cpp.o
[  6%] Building CXX object aws-cpp-sdk-batch/CMakeFiles/aws-cpp-sdk-batch.dir/source/model/CreateJobQueueRequest.cpp.o
[  6%] Building CXX object aws-cpp-sdk-batch/CMakeFiles/aws-cpp-sdk-batch.dir/source/model/CreateJobQueueResult.cpp.o
[  6%] Building CXX object aws-cpp-sdk-batch/CMakeFiles/aws-cpp-sdk-batch.dir/source/model/DeleteComputeEnvironmentRequest.cpp.o
building of '/nix/store/f9p0zvnbncyra3rm005ri37xfl09pn7d-aws-sdk-cpp-1.4.78.drv' timed out after 3600 seconds
error: build of '/nix/store/f9p0zvnbncyra3rm005ri37xfl09pn7d-aws-sdk-cpp-1.4.78.drv' failed
```
