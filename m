From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.60 -> 1.4.65
Date: Thu, 14 Jun 2018 21:03:18 +0000
Message-ID: <42035.c397437488@nixpkgs.nixlore.dev>
In-Reply-To: <42035@nixpkgs.nixlore.dev>
References: <42035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42035#issuecomment-397437488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42035&attempt_id=eac93492-f08c-427b-aa2f-2a4eae870cc7)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 38%] Building CXX object aws-cpp-sdk-elasticmapreduce/CMakeFiles/aws-cpp-sdk-elasticmapreduce.dir/source/model/InstanceGroupState.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/GetPasswordDataRequest.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/GetPasswordDataResponse.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-elasticmapreduce/CMakeFiles/aws-cpp-sdk-elasticmapreduce.dir/source/model/InstanceGroupStateChangeReason.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/GetReservedInstancesExchangeQuoteRequest.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-ec2/CMakeFiles/aws-cpp-sdk-ec2.dir/source/model/GetReservedInstancesExchangeQuoteResponse.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-elasticmapreduce/CMakeFiles/aws-cpp-sdk-elasticmapreduce.dir/source/model/InstanceGroupStateChangeReasonCode.cpp.o
[ 38%] Building CXX object aws-cpp-sdk-elastictranscoder/CMakeFiles/aws-cpp-sdk-elastictranscoder.dir/source/model/JobAlbumArt.cpp.o
building of '/nix/store/qnyg3yza9nlssgk16fp1r3bbwn4nv3d4-aws-sdk-cpp-1.4.65.drv' timed out after 1800 seconds
error: build of '/nix/store/qnyg3yza9nlssgk16fp1r3bbwn4nv3d4-aws-sdk-cpp-1.4.65.drv' failed
```
