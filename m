From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.10 -> 1.4.15
Date: Thu, 15 Mar 2018 05:29:53 +0000
Message-ID: <37054.c373265476@nixpkgs.nixlore.dev>
In-Reply-To: <37054@nixpkgs.nixlore.dev>
References: <37054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37054#issuecomment-373265476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37054&attempt_id=fa454c58-b70d-4c28-8cf2-1c384f295298)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[  9%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/BatchDetachFromIndexResponse.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudhsm/CMakeFiles/aws-cpp-sdk-cloudhsm.dir/source/model/DescribeHsmResult.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudsearch/CMakeFiles/aws-cpp-sdk-cloudsearch.dir/source/model/DefineExpressionResult.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudfront/CMakeFiles/aws-cpp-sdk-cloudfront.dir/source/model/DeleteCloudFrontOriginAccessIdentity2017_03_25Request.cpp.o
[  9%] Building CXX object aws-cpp-sdk-autoscaling/CMakeFiles/aws-cpp-sdk-autoscaling.dir/source/model/MetricCollectionType.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/DescribeAccountLimitsResult.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudhsmv2/CMakeFiles/aws-cpp-sdk-cloudhsmv2.dir/source/model/InitializeClusterRequest.cpp.o
[  9%] Building CXX object aws-cpp-sdk-apigateway/CMakeFiles/aws-cpp-sdk-apigateway.dir/source/model/GetModelRequest.cpp.o
building of '/nix/store/4nqzl5hdvybx91md5hk7zk13wrdkldx1-aws-sdk-cpp-1.4.15.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/4nqzl5hdvybx91md5hk7zk13wrdkldx1-aws-sdk-cpp-1.4.15.drv' failed
```
