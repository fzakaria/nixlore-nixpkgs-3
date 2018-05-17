From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.40 -> 1.4.50
Date: Thu, 17 May 2018 19:42:06 +0000
Message-ID: <40694.c389985586@nixpkgs.nixlore.dev>
In-Reply-To: <40694@nixpkgs.nixlore.dev>
References: <40694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40694#issuecomment-389985586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40694&attempt_id=e0fcb668-2704-4742-962b-f01a664d0a8a)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 38%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/Ipv6Range.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-es/CMakeFiles/aws-cpp-sdk-es.dir/source/model/ElasticsearchClusterConfig.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-email/CMakeFiles/aws-cpp-sdk-email.dir/source/model/DeleteConfigurationSetTrackingOptionsRequest.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/KeyPairInfo.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-es/CMakeFiles/aws-cpp-sdk-es.dir/source/model/ElasticsearchClusterConfigStatus.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-events/CMakeFiles/aws-cpp-sdk-events.dir/source/CloudWatchEventsEndpoint.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/LaunchPermission.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-email/CMakeFiles/aws-cpp-sdk-email.dir/source/model/DeleteConfigurationSetTrackingOptionsResult.cpp.o
building of '/nix/store/3fabhxdkvq1yn0yn4bb9c2w6y54vp9di-aws-sdk-cpp-1.4.50.drv' timed out after 1800 seconds
error: build of '/nix/store/3fabhxdkvq1yn0yn4bb9c2w6y54vp9di-aws-sdk-cpp-1.4.50.drv' failed
```
