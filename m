From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.10 -> 1.4.15
Date: Thu, 15 Mar 2018 03:10:32 +0000
Message-ID: <37054.c373246578@nixpkgs.nixlore.dev>
In-Reply-To: <37054@nixpkgs.nixlore.dev>
References: <37054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37054#issuecomment-373246578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37054&attempt_id=a133ef98-467d-4663-a3aa-cf038e19e0f3)

Attempted: aws-sdk-cpp, nix, hydra

Partial log (click to expand)
```
[  8%] Building CXX object aws-cpp-sdk-cloud9/CMakeFiles/aws-cpp-sdk-cloud9.dir/source/model/UpdateEnvironmentMembershipRequest.cpp.o
[  8%] Building CXX object aws-cpp-sdk-cloud9/CMakeFiles/aws-cpp-sdk-cloud9.dir/source/model/UpdateEnvironmentMembershipResult.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloud9/CMakeFiles/aws-cpp-sdk-cloud9.dir/source/model/UpdateEnvironmentRequest.cpp.o
[  9%] Building CXX object aws-cpp-sdk-cloud9/CMakeFiles/aws-cpp-sdk-cloud9.dir/source/model/UpdateEnvironmentResult.cpp.o
[  9%] Linking CXX shared library libaws-cpp-sdk-cloud9.so
[  9%] Built target aws-cpp-sdk-cloud9
Scanning dependencies of target aws-cpp-sdk-clouddirectory
[  9%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/CloudDirectoryClient.cpp.o
building of '/nix/store/hf35q7prv18i5w63scli25iralrzgjrg-aws-sdk-cpp-1.4.15.drv' timed out after 3600 seconds
error: build of '/nix/store/hf35q7prv18i5w63scli25iralrzgjrg-aws-sdk-cpp-1.4.15.drv' failed
```
