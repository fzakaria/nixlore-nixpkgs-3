From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.10 -> 1.4.15
Date: Thu, 15 Mar 2018 02:39:57 +0000
Message-ID: <37054.c373241519@nixpkgs.nixlore.dev>
In-Reply-To: <37054@nixpkgs.nixlore.dev>
References: <37054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37054#issuecomment-373241519
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37054&attempt_id=e654f183-2c9a-45c6-8d61-5bae76c90860)

Attempted: aws-sdk-cpp, nix

The following builds were skipped because they don't evaluate on x86_64-darwin: hydra

Partial log (click to expand)
```
[  8%] Building CXX object aws-cpp-sdk-apigateway/CMakeFiles/aws-cpp-sdk-apigateway.dir/source/model/GetDomainNamesRequest.cpp.o
[  8%] Building CXX object aws-cpp-sdk-cloudfront/CMakeFiles/aws-cpp-sdk-cloudfront.dir/source/model/CreateDistribution2017_03_25Request.cpp.o
[  8%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/ContinueUpdateRollbackResult.cpp.o
[  8%] Building CXX object aws-cpp-sdk-autoscaling/CMakeFiles/aws-cpp-sdk-autoscaling.dir/source/model/DetachLoadBalancersResult.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudhsmv2/CMakeFiles/aws-cpp-sdk-cloudhsmv2.dir/source/CloudHSMV2Endpoint.cpp.o
[  9%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/AttachTypedLinkResult.cpp.o
[  9%] Building CXX object aws-cpp-sdk-apigateway/CMakeFiles/aws-cpp-sdk-apigateway.dir/source/model/GetDomainNamesResult.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudfront/CMakeFiles/aws-cpp-sdk-cloudfront.dir/source/model/CreateDistribution2017_03_25Result.cpp.o
building of '/nix/store/4nqzl5hdvybx91md5hk7zk13wrdkldx1-aws-sdk-cpp-1.4.15.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/4nqzl5hdvybx91md5hk7zk13wrdkldx1-aws-sdk-cpp-1.4.15.drv', '/nix/store/9lq3jajv2gsibrj8v1m5xg3ij9ndr90b-nix-2.0.drv' failed
```
