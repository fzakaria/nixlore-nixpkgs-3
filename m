From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.10 -> 1.4.15
Date: Tue, 20 Mar 2018 01:48:26 +0000
Message-ID: <37054.c374444618@nixpkgs.nixlore.dev>
In-Reply-To: <37054@nixpkgs.nixlore.dev>
References: <37054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37054#issuecomment-374444618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37054&attempt_id=69b29fba-66f6-45f1-95e4-fa210815ecaf)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[  9%] Building CXX object aws-cpp-sdk-cloudhsmv2/CMakeFiles/aws-cpp-sdk-cloudhsmv2.dir/source/model/DeleteHsmRequest.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudhsm/CMakeFiles/aws-cpp-sdk-cloudhsm.dir/source/model/DeleteHapgResult.cpp.o
[  9%] Building CXX object aws-cpp-sdk-autoscaling/CMakeFiles/aws-cpp-sdk-autoscaling.dir/source/model/LaunchConfiguration.cpp.o
[  9%] Building CXX object aws-cpp-sdk-apigateway/CMakeFiles/aws-cpp-sdk-apigateway.dir/source/model/GetIntegrationResult.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudsearch/CMakeFiles/aws-cpp-sdk-cloudsearch.dir/source/model/CreateDomainResult.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/DeleteStackRequest.cpp.o
[  9%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/BatchAttachTypedLinkResponse.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudfront/CMakeFiles/aws-cpp-sdk-cloudfront.dir/source/model/CustomErrorResponses.cpp.o
building of '/nix/store/5mkaij8kssg2dx9yhxznzl7349mc3qhx-aws-sdk-cpp-1.4.15.drv' timed out after 1800 seconds
error: build of '/nix/store/5mkaij8kssg2dx9yhxznzl7349mc3qhx-aws-sdk-cpp-1.4.15.drv' failed
```
