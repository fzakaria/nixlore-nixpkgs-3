From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.50 -> 1.4.60
Date: Thu, 07 Jun 2018 13:03:46 +0000
Message-ID: <41630.c395412541@nixpkgs.nixlore.dev>
In-Reply-To: <41630@nixpkgs.nixlore.dev>
References: <41630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41630#issuecomment-395412541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41630&attempt_id=df90ce42-e9df-469a-b525-23de4096e6fe)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 38%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/EnableVpcClassicLinkResponse.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-email/CMakeFiles/aws-cpp-sdk-email.dir/source/model/BounceAction.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-elastictranscoder/CMakeFiles/aws-cpp-sdk-elastictranscoder.dir/source/model/Job.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/EventCode.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-email/CMakeFiles/aws-cpp-sdk-email.dir/source/model/BounceType.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/EventInformation.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-email/CMakeFiles/aws-cpp-sdk-email.dir/source/model/BouncedRecipientInfo.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/EventType.cpp.o
building of '/nix/store/gwk0h5iv5gy0m09mzq9g64m1dr9z4sva-aws-sdk-cpp-1.4.60.drv' timed out after 1800 seconds
error: build of '/nix/store/gwk0h5iv5gy0m09mzq9g64m1dr9z4sva-aws-sdk-cpp-1.4.60.drv' failed
```
