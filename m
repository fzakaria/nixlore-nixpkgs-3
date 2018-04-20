From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.24 -> 1.4.33
Date: Fri, 20 Apr 2018 18:47:47 +0000
Message-ID: <39268.c383188281@nixpkgs.nixlore.dev>
In-Reply-To: <39268@nixpkgs.nixlore.dev>
References: <39268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39268#issuecomment-383188281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39268&attempt_id=5cbdbb59-c4b4-4f76-ae08-0ff341c6bcc6)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[  8%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/AttributeKeyAndValue.cpp.o
[  8%] Building CXX object aws-cpp-sdk-cloudfront/CMakeFiles/aws-cpp-sdk-cloudfront.dir/source/CloudFrontClient.cpp.o
[  8%] Building CXX object aws-cpp-sdk-cloud9/CMakeFiles/aws-cpp-sdk-cloud9.dir/source/model/UpdateEnvironmentMembershipRequest.cpp.o
[  8%] Building CXX object aws-cpp-sdk-apigateway/CMakeFiles/aws-cpp-sdk-apigateway.dir/source/model/GetGatewayResponsesRequest.cpp.o
[  8%] Building CXX object aws-cpp-sdk-autoscaling/CMakeFiles/aws-cpp-sdk-autoscaling.dir/source/model/ExecutePolicyRequest.cpp.o
[  8%] Linking CXX shared library libaws-cpp-sdk-ce.dylib
[  8%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/AccountGateResult.cpp.o
[  8%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/AttributeNameAndValue.cpp.o
building of '/nix/store/n4p32a9c3ivbhgb1bfa85jid61g691gx-aws-sdk-cpp-1.4.33.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/n4p32a9c3ivbhgb1bfa85jid61g691gx-aws-sdk-cpp-1.4.33.drv' failed
```
