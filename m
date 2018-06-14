From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.60 -> 1.4.65
Date: Thu, 14 Jun 2018 20:30:12 +0000
Message-ID: <42035.c397428346@nixpkgs.nixlore.dev>
In-Reply-To: <42035@nixpkgs.nixlore.dev>
References: <42035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42035#issuecomment-397428346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42035&attempt_id=7ba3f2f8-2134-4eb9-9c3c-f411808defb1)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[  1%] Building CXX object aws-cpp-sdk-alexaforbusiness/CMakeFiles/aws-cpp-sdk-alexaforbusiness.dir/source/model/UpdateSkillGroupRequest.cpp.o
[  1%] Building CXX object aws-cpp-sdk-alexaforbusiness/CMakeFiles/aws-cpp-sdk-alexaforbusiness.dir/source/model/UpdateSkillGroupResult.cpp.o
[  1%] Building CXX object aws-cpp-sdk-alexaforbusiness/CMakeFiles/aws-cpp-sdk-alexaforbusiness.dir/source/model/UserData.cpp.o
[  1%] Building CXX object aws-cpp-sdk-alexaforbusiness/CMakeFiles/aws-cpp-sdk-alexaforbusiness.dir/source/model/WakeWord.cpp.o
[  1%] Linking CXX shared library libaws-cpp-sdk-alexaforbusiness.dylib
[  1%] Built target aws-cpp-sdk-alexaforbusiness
Scanning dependencies of target aws-cpp-sdk-apigateway
[  1%] Building CXX object aws-cpp-sdk-apigateway/CMakeFiles/aws-cpp-sdk-apigateway.dir/source/APIGatewayClient.cpp.o
building of '/nix/store/fj4ir3dcz6qbxghw46dby5wzr4lxr3gm-aws-sdk-cpp-1.4.65.drv' timed out after 1800 seconds
error: build of '/nix/store/fj4ir3dcz6qbxghw46dby5wzr4lxr3gm-aws-sdk-cpp-1.4.65.drv' failed
```
