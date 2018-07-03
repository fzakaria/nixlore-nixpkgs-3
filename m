From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Tue, 03 Jul 2018 20:18:08 +0000
Message-ID: <42932.c402280143@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#issuecomment-402280143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42932&attempt_id=8c553fc9-f2b4-4585-864c-d203eb730162)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 66%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/AvailableCapacity.cpp.o
[ 66%] Building CXX object aws-cpp-sdk-gamelift/CMakeFiles/aws-cpp-sdk-gamelift.dir/source/model/PlayerSession.cpp.o
[ 66%] Building CXX object aws-cpp-sdk-sagemaker/CMakeFiles/aws-cpp-sdk-sagemaker.dir/source/model/RecordWrapper.cpp.o
[ 66%] Building CXX object aws-cpp-sdk-rekognition/CMakeFiles/aws-cpp-sdk-rekognition.dir/source/model/S3Object.cpp.o
[ 66%] Building CXX object aws-cpp-sdk-storagegateway/CMakeFiles/aws-cpp-sdk-storagegateway.dir/source/model/DeviceiSCSIAttributes.cpp.o
[ 66%] Building CXX object aws-cpp-sdk-s3/CMakeFiles/aws-cpp-sdk-s3.dir/source/model/GetBucketTaggingRequest.cpp.o
[ 66%] Building CXX object aws-cpp-sdk-waf-regional/CMakeFiles/aws-cpp-sdk-waf-regional.dir/source/model/CreateSqlInjectionMatchSetRequest.cpp.o
[ 66%] Building CXX object aws-cpp-sdk-servicecatalog/CMakeFiles/aws-cpp-sdk-servicecatalog.dir/source/model/DescribeProductViewResult.cpp.o
building of '/nix/store/00aq1vs45as81sf7z57pzscvrnlkrdnj-aws-sdk-cpp-1.4.70.drv' timed out after 3600 seconds
error: build of '/nix/store/00aq1vs45as81sf7z57pzscvrnlkrdnj-aws-sdk-cpp-1.4.70.drv' failed
```
