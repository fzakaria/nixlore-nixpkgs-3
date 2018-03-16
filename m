From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.3.22 -> 1.4.10
Date: Fri, 16 Mar 2018 12:29:15 +0000
Message-ID: <37166.c373698838@nixpkgs.nixlore.dev>
In-Reply-To: <37166@nixpkgs.nixlore.dev>
References: <37166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37166#issuecomment-373698838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37166&attempt_id=cdf5fbb0-ed63-4cc4-8f48-581fcf18f494)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[  8%] Building CXX object aws-cpp-sdk-cloudsearch/CMakeFiles/aws-cpp-sdk-cloudsearch.dir/source/model/AlgorithmicStemming.cpp.o
[  8%] Building CXX object aws-cpp-sdk-apigateway/CMakeFiles/aws-cpp-sdk-apigateway.dir/source/model/GetModelTemplateRequest.cpp.o
[  8%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/BatchDetachObjectResponse.cpp.o
[  8%] Building CXX object aws-cpp-sdk-autoscaling/CMakeFiles/aws-cpp-sdk-autoscaling.dir/source/model/NotificationConfiguration.cpp.o
[  8%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/DescribeAccountLimitsResult.cpp.o
[  8%] Building CXX object aws-cpp-sdk-cloudhsmv2/CMakeFiles/aws-cpp-sdk-cloudhsmv2.dir/source/model/DescribeBackupsRequest.cpp.o
[  8%] Building CXX object aws-cpp-sdk-cloudhsm/CMakeFiles/aws-cpp-sdk-cloudhsm.dir/source/model/DescribeLunaClientRequest.cpp.o
[  8%] Building CXX object aws-cpp-sdk-cloudfront/CMakeFiles/aws-cpp-sdk-cloudfront.dir/source/model/CreateStreamingDistribution2017_03_25Request.cpp.o
building of '/nix/store/j0xz2hcpf0g25k1bzzl30h6a25pnr0mk-aws-sdk-cpp-1.4.10.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/j0xz2hcpf0g25k1bzzl30h6a25pnr0mk-aws-sdk-cpp-1.4.10.drv' failed
```
