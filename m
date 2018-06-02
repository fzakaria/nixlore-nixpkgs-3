From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.40 -> 1.4.50
Date: Sat, 02 Jun 2018 08:35:22 +0000
Message-ID: <40694.c394070162@nixpkgs.nixlore.dev>
In-Reply-To: <40694@nixpkgs.nixlore.dev>
References: <40694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40694#issuecomment-394070162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40694&attempt_id=ecf135dc-3a57-4442-9cd2-c469a3229bde)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 27%] Building CXX object aws-cpp-sdk-elasticache/CMakeFiles/aws-cpp-sdk-elasticache.dir/source/ElastiCacheClient.cpp.o
[ 27%] Building CXX object aws-cpp-sdk-ecr/CMakeFiles/aws-cpp-sdk-ecr.dir/source/model/ImageFailureCode.cpp.o
[ 27%] Building CXX object aws-cpp-sdk-ecs/CMakeFiles/aws-cpp-sdk-ecs.dir/source/model/AssignPublicIp.cpp.o
[ 27%] Building CXX object aws-cpp-sdk-ecr/CMakeFiles/aws-cpp-sdk-ecr.dir/source/model/ImageIdentifier.cpp.o
[ 27%] Building CXX object aws-cpp-sdk-ecs/CMakeFiles/aws-cpp-sdk-ecs.dir/source/model/Attachment.cpp.o
[ 27%] Building CXX object aws-cpp-sdk-ecr/CMakeFiles/aws-cpp-sdk-ecr.dir/source/model/InitiateLayerUploadRequest.cpp.o
[ 27%] Building CXX object aws-cpp-sdk-ecs/CMakeFiles/aws-cpp-sdk-ecs.dir/source/model/AttachmentStateChange.cpp.o
[ 27%] Building CXX object aws-cpp-sdk-ecr/CMakeFiles/aws-cpp-sdk-ecr.dir/source/model/InitiateLayerUploadResult.cpp.o
building of '/nix/store/la57rhl1x5w0rv1gwjbpblxd4pcq1r36-aws-sdk-cpp-1.4.50.drv' timed out after 1800 seconds
error: build of '/nix/store/la57rhl1x5w0rv1gwjbpblxd4pcq1r36-aws-sdk-cpp-1.4.50.drv' failed
```
