From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.78 -> 1.4.82
Date: Wed, 11 Jul 2018 19:44:46 +0000
Message-ID: <43371.c404287973@nixpkgs.nixlore.dev>
In-Reply-To: <43371@nixpkgs.nixlore.dev>
References: <43371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43371#issuecomment-404287973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43371&attempt_id=f67a156e-0f22-47d2-b4ab-edd1520f1aa2)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/CloudFormationErrorMarshaller.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/CloudFormationErrors.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/AccountGateResult.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/AccountGateStatus.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/AccountLimit.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/CancelUpdateStackRequest.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/Capability.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/Change.cpp.o
building of '/nix/store/jffllghhiql4my6cd7l32z27a7vgr4xh-aws-sdk-cpp-1.4.82.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/jffllghhiql4my6cd7l32z27a7vgr4xh-aws-sdk-cpp-1.4.82.drv' failed
```
