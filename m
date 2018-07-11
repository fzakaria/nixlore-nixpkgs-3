From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.78 -> 1.4.82
Date: Wed, 11 Jul 2018 18:03:31 +0000
Message-ID: <43371.c404259731@nixpkgs.nixlore.dev>
In-Reply-To: <43371@nixpkgs.nixlore.dev>
References: <43371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43371#issuecomment-404259731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43371&attempt_id=84c0beb8-03ad-41fc-b5e2-49bf1fb0ad79)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 12%] Building CXX object aws-cpp-sdk-cloudfront/CMakeFiles/aws-cpp-sdk-cloudfront.dir/source/model/QueryStringCacheKeys.cpp.o
[ 12%] Linking CXX shared library libaws-cpp-sdk-cloudhsm.so
[ 12%] Building CXX object aws-cpp-sdk-cloudfront/CMakeFiles/aws-cpp-sdk-cloudfront.dir/source/model/Restrictions.cpp.o
[ 12%] Building CXX object aws-cpp-sdk-cloudfront/CMakeFiles/aws-cpp-sdk-cloudfront.dir/source/model/S3Origin.cpp.o
[ 12%] Built target aws-cpp-sdk-cloudhsm
Scanning dependencies of target aws-cpp-sdk-cloudhsmv2
[ 12%] Building CXX object aws-cpp-sdk-cloudhsmv2/CMakeFiles/aws-cpp-sdk-cloudhsmv2.dir/source/CloudHSMV2Client.cpp.o
[ 12%] Building CXX object aws-cpp-sdk-cloudfront/CMakeFiles/aws-cpp-sdk-cloudfront.dir/source/model/S3OriginConfig.cpp.o
building of ‘/nix/store/g67qjfbiw3br9sqri740lqgfbmchl212-aws-sdk-cpp-1.4.82.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/g67qjfbiw3br9sqri740lqgfbmchl212-aws-sdk-cpp-1.4.82.drv’ failed
```
