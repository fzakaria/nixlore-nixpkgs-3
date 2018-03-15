From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.10 -> 1.4.15
Date: Thu, 15 Mar 2018 02:50:54 +0000
Message-ID: <37054.c373243390@nixpkgs.nixlore.dev>
In-Reply-To: <37054@nixpkgs.nixlore.dev>
References: <37054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37054#issuecomment-373243390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37054&attempt_id=7f93558c-f05c-4759-9f1b-b09e850c9d97)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 34%] Building CXX object aws-cpp-sdk-elastictranscoder/CMakeFiles/aws-cpp-sdk-elastictranscoder.dir/source/model/AudioParameters.cpp.o
[ 34%] Building CXX object aws-cpp-sdk-elastictranscoder/CMakeFiles/aws-cpp-sdk-elastictranscoder.dir/source/model/CancelJobRequest.cpp.o
[ 34%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/CreateLaunchTemplateVersionResponse.cpp.o
[ 34%] Building CXX object aws-cpp-sdk-elasticloadbalancingv2/CMakeFiles/aws-cpp-sdk-elasticloadbalancingv2.dir/source/model/ModifyTargetGroupResult.cpp.o
[ 34%] Building CXX object aws-cpp-sdk-elastictranscoder/CMakeFiles/aws-cpp-sdk-elastictranscoder.dir/source/model/CancelJobResult.cpp.o
[ 34%] Building CXX object aws-cpp-sdk-elasticloadbalancingv2/CMakeFiles/aws-cpp-sdk-elasticloadbalancingv2.dir/source/model/ProtocolEnum.cpp.o
[ 34%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/CreateNatGatewayRequest.cpp.o
[ 34%] Building CXX object aws-cpp-sdk-elastictranscoder/CMakeFiles/aws-cpp-sdk-elastictranscoder.dir/source/model/CaptionFormat.cpp.o
building of '/nix/store/4nqzl5hdvybx91md5hk7zk13wrdkldx1-aws-sdk-cpp-1.4.15.drv' timed out after 1800 seconds
error: build of '/nix/store/4nqzl5hdvybx91md5hk7zk13wrdkldx1-aws-sdk-cpp-1.4.15.drv' failed
```
