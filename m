From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.65 -> 1.4.70
Date: Sun, 24 Jun 2018 13:42:21 +0000
Message-ID: <42522.c399757634@nixpkgs.nixlore.dev>
In-Reply-To: <42522@nixpkgs.nixlore.dev>
References: <42522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42522#issuecomment-399757634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42522&attempt_id=24376414-dcfe-4232-bd1c-24ddfcfd74a7)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[  8%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/BatchUpdateLinkAttributes.cpp.o
[  8%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/BatchUpdateLinkAttributesResponse.cpp.o
[  8%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/BatchUpdateObjectAttributes.cpp.o
[  8%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/BatchUpdateObjectAttributesResponse.cpp.o
[  8%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/BatchWriteExceptionType.cpp.o
[  8%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/BatchWriteOperation.cpp.o
[  8%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/BatchWriteOperationResponse.cpp.o
[  8%] Building CXX object aws-cpp-sdk-clouddirectory/CMakeFiles/aws-cpp-sdk-clouddirectory.dir/source/model/BatchWriteRequest.cpp.o
building of '/nix/store/1nnmf0qfcz55vnmmwbbq4v09yak4vsjp-aws-sdk-cpp-1.4.70.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/1nnmf0qfcz55vnmmwbbq4v09yak4vsjp-aws-sdk-cpp-1.4.70.drv' failed
```
