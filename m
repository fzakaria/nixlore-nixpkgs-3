From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.3.22 -> 1.4.10
Date: Fri, 16 Mar 2018 12:29:08 +0000
Message-ID: <37166.c373698800@nixpkgs.nixlore.dev>
In-Reply-To: <37166@nixpkgs.nixlore.dev>
References: <37166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37166#issuecomment-373698800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37166&attempt_id=28bcf6a7-e044-4ec9-b323-df25bebb6ecf)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 43%] Building CXX object aws-cpp-sdk-gamelift/CMakeFiles/aws-cpp-sdk-gamelift.dir/source/model/EC2InstanceLimit.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-glacier/CMakeFiles/aws-cpp-sdk-glacier.dir/source/model/UploadListElement.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-glue/CMakeFiles/aws-cpp-sdk-glue.dir/source/model/CreateClassifierResult.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/LaunchTemplateVersion.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-gamelift/CMakeFiles/aws-cpp-sdk-gamelift.dir/source/model/EC2InstanceType.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-glacier/CMakeFiles/aws-cpp-sdk-glacier.dir/source/model/UploadMultipartPartRequest.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-glue/CMakeFiles/aws-cpp-sdk-glue.dir/source/model/CreateConnectionRequest.cpp.o
[ 43%] Building CXX object aws-cpp-sdk-gamelift/CMakeFiles/aws-cpp-sdk-gamelift.dir/source/model/Event.cpp.o
building of ‘/nix/store/711x7jb4fiw7hl9klczkh92lb16257p3-aws-sdk-cpp-1.4.10.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/711x7jb4fiw7hl9klczkh92lb16257p3-aws-sdk-cpp-1.4.10.drv’ failed
```
