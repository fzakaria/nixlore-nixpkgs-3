From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.70 -> 1.4.78
Date: Thu, 05 Jul 2018 00:33:32 +0000
Message-ID: <43053.c402576268@nixpkgs.nixlore.dev>
In-Reply-To: <43053@nixpkgs.nixlore.dev>
References: <43053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43053#issuecomment-402576268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43053&attempt_id=15accdc8-b6c6-489f-896a-135de092363f)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/AccountGateStatus.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/AccountLimit.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/CancelUpdateStackRequest.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/Capability.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/Change.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/ChangeAction.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/ChangeSetStatus.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloudformation/CMakeFiles/aws-cpp-sdk-cloudformation.dir/source/model/ChangeSetSummary.cpp.o
building of '/nix/store/2plvlsl9s2v8vcq5mfsi1cg83a75qly6-aws-sdk-cpp-1.4.78.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/2plvlsl9s2v8vcq5mfsi1cg83a75qly6-aws-sdk-cpp-1.4.78.drv' failed
```
