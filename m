From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.50 -> 1.4.60
Date: Thu, 07 Jun 2018 13:03:32 +0000
Message-ID: <41630.c395412473@nixpkgs.nixlore.dev>
In-Reply-To: <41630@nixpkgs.nixlore.dev>
References: <41630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41630#issuecomment-395412473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41630&attempt_id=0d089ea6-57de-48d8-8668-0173a9a1fba7)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 35%] Building CXX object aws-cpp-sdk-elasticloadbalancingv2/CMakeFiles/aws-cpp-sdk-elasticloadbalancingv2.dir/source/model/DeregisterTargetsResult.cpp.o
[ 35%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/CreateImageRequest.cpp.o
[ 35%] Linking CXX shared library libaws-cpp-sdk-elasticloadbalancing.dylib
[ 35%] Built target aws-cpp-sdk-elasticloadbalancing
[ 35%] Building CXX object aws-cpp-sdk-elasticmapreduce/CMakeFiles/aws-cpp-sdk-elasticmapreduce.dir/source/model/DescribeSecurityConfigurationRequest.cpp.o
[ 35%] Building CXX object aws-cpp-sdk-elasticloadbalancingv2/CMakeFiles/aws-cpp-sdk-elasticloadbalancingv2.dir/source/model/DescribeAccountLimitsRequest.cpp.o
[ 35%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/CreateImageResponse.cpp.o
[ 35%] Building CXX object aws-cpp-sdk-elasticmapreduce/CMakeFiles/aws-cpp-sdk-elasticmapreduce.dir/source/model/DescribeSecurityConfigurationResult.cpp.o
building of '/nix/store/0jxf76a12dyk3z0dghqgc3k0p7ggy4sp-aws-sdk-cpp-1.4.60.drv' timed out after 1800 seconds
error: build of '/nix/store/0jxf76a12dyk3z0dghqgc3k0p7ggy4sp-aws-sdk-cpp-1.4.60.drv' failed
```
