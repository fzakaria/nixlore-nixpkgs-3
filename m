From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.40 -> 1.4.50
Date: Thu, 17 May 2018 19:42:11 +0000
Message-ID: <40694.c389985620@nixpkgs.nixlore.dev>
In-Reply-To: <40694@nixpkgs.nixlore.dev>
References: <40694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40694#issuecomment-389985620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40694&attempt_id=fceb4225-b44f-4c83-adaf-0b913ee914ca)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 33%] Building CXX object aws-cpp-sdk-elasticloadbalancingv2/CMakeFiles/aws-cpp-sdk-elasticloadbalancingv2.dir/source/model/ResponseMetadata.cpp.o
[ 33%] Linking CXX shared library libaws-cpp-sdk-elasticloadbalancing.dylib
[ 33%] Built target aws-cpp-sdk-elasticloadbalancing
[ 33%] Building CXX object aws-cpp-sdk-elasticmapreduce/CMakeFiles/aws-cpp-sdk-elasticmapreduce.dir/source/model/CloudWatchAlarmDefinition.cpp.o
[ 33%] Building CXX object aws-cpp-sdk-elasticloadbalancingv2/CMakeFiles/aws-cpp-sdk-elasticloadbalancingv2.dir/source/model/Rule.cpp.o
[ 33%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/CreateVpcEndpointServiceConfigurationRequest.cpp.o
[ 33%] Building CXX object aws-cpp-sdk-elasticmapreduce/CMakeFiles/aws-cpp-sdk-elasticmapreduce.dir/source/model/Cluster.cpp.o
[ 33%] Building CXX object aws-cpp-sdk-elasticloadbalancingv2/CMakeFiles/aws-cpp-sdk-elasticloadbalancingv2.dir/source/model/RuleCondition.cpp.o
building of '/nix/store/ncqs7dzv13d4mhcm69n2bcx82wmyzcky-aws-sdk-cpp-1.4.50.drv' timed out after 1800 seconds
error: build of '/nix/store/ncqs7dzv13d4mhcm69n2bcx82wmyzcky-aws-sdk-cpp-1.4.50.drv' failed
```
