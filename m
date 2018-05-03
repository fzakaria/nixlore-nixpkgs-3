From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.33 -> 1.4.40
Date: Thu, 03 May 2018 04:33:24 +0000
Message-ID: <39904.c386189116@nixpkgs.nixlore.dev>
In-Reply-To: <39904@nixpkgs.nixlore.dev>
References: <39904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39904#issuecomment-386189116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39904&attempt_id=fe0561fa-9cb7-4cda-8bc8-28357e5d425d)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[ 13%] Building CXX object aws-cpp-sdk-cloudsearch/CMakeFiles/aws-cpp-sdk-cloudsearch.dir/source/model/DeleteIndexFieldResult.cpp.o
[ 13%] Building CXX object aws-cpp-sdk-cloudsearch/CMakeFiles/aws-cpp-sdk-cloudsearch.dir/source/model/DeleteSuggesterRequest.cpp.o
[ 13%] Building CXX object aws-cpp-sdk-cloudsearch/CMakeFiles/aws-cpp-sdk-cloudsearch.dir/source/model/DeleteSuggesterResult.cpp.o
[ 13%] Building CXX object aws-cpp-sdk-cloudsearch/CMakeFiles/aws-cpp-sdk-cloudsearch.dir/source/model/DescribeAnalysisSchemesRequest.cpp.o
[ 13%] Building CXX object aws-cpp-sdk-cloudsearch/CMakeFiles/aws-cpp-sdk-cloudsearch.dir/source/model/DescribeAnalysisSchemesResult.cpp.o
[ 13%] Building CXX object aws-cpp-sdk-cloudsearch/CMakeFiles/aws-cpp-sdk-cloudsearch.dir/source/model/DescribeAvailabilityOptionsRequest.cpp.o
[ 13%] Building CXX object aws-cpp-sdk-cloudsearch/CMakeFiles/aws-cpp-sdk-cloudsearch.dir/source/model/DescribeAvailabilityOptionsResult.cpp.o
[ 13%] Building CXX object aws-cpp-sdk-cloudsearch/CMakeFiles/aws-cpp-sdk-cloudsearch.dir/source/model/DescribeDomainsRequest.cpp.o
building of '/nix/store/j84gr6g7p3z7mkb0n45rcvrxmcb626zg-aws-sdk-cpp-1.4.40.drv' timed out after 1800 seconds
error: build of '/nix/store/j84gr6g7p3z7mkb0n45rcvrxmcb626zg-aws-sdk-cpp-1.4.40.drv' failed
```
