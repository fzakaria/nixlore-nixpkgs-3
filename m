From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Tue, 03 Jul 2018 19:46:02 +0000
Message-ID: <42932.c402272117@nixpkgs.nixlore.dev>
In-Reply-To: <42932@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#issuecomment-402272117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42932&attempt_id=991127bd-bc99-4667-b530-89a3ab324489)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 37%] Building CXX object aws-cpp-sdk-es/CMakeFiles/aws-cpp-sdk-es.dir/source/model/AddTagsRequest.cpp.o
[ 37%] Building CXX object aws-cpp-sdk-elasticmapreduce/CMakeFiles/aws-cpp-sdk-elasticmapreduce.dir/source/model/SpotProvisioningSpecification.cpp.o
[ 37%] Building CXX object aws-cpp-sdk-email/CMakeFiles/aws-cpp-sdk-email.dir/source/model/DeleteIdentityPolicyResult.cpp.o
[ 37%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/DescribeSnapshotAttributeResponse.cpp.o
[ 37%] Building CXX object aws-cpp-sdk-elasticmapreduce/CMakeFiles/aws-cpp-sdk-elasticmapreduce.dir/source/model/SpotProvisioningTimeoutAction.cpp.o
[ 37%] Building CXX object aws-cpp-sdk-email/CMakeFiles/aws-cpp-sdk-email.dir/source/model/DeleteIdentityRequest.cpp.o
[ 37%] Building CXX object aws-cpp-sdk-es/CMakeFiles/aws-cpp-sdk-es.dir/source/model/AdditionalLimit.cpp.o
[ 37%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/DescribeSnapshotsRequest.cpp.o
building of '/nix/store/hmmydpyz91vkrkywjz3kan1bly8fd7qv-aws-sdk-cpp-1.4.70.drv' timed out after 1800 seconds
error: build of '/nix/store/hmmydpyz91vkrkywjz3kan1bly8fd7qv-aws-sdk-cpp-1.4.70.drv' failed
```
