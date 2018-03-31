From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.15 -> 1.4.24
Date: Sat, 31 Mar 2018 22:56:03 +0000
Message-ID: <38261.c377729237@nixpkgs.nixlore.dev>
In-Reply-To: <38261@nixpkgs.nixlore.dev>
References: <38261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38261#issuecomment-377729237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38261&attempt_id=a196edd3-382c-4571-8892-899b0b5ce08e)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[  1%] Building CXX object aws-cpp-sdk-appstream/CMakeFiles/aws-cpp-sdk-appstream.dir/source/model/CreateStackRequest.cpp.o
[  1%] Building CXX object aws-cpp-sdk-athena/CMakeFiles/aws-cpp-sdk-athena.dir/source/model/GetQueryResultsResult.cpp.o
[  1%] Building CXX object aws-cpp-sdk-alexaforbusiness/CMakeFiles/aws-cpp-sdk-alexaforbusiness.dir/source/model/DeleteRoomSkillParameterRequest.cpp.o
[  1%] Building CXX object aws-cpp-sdk-apigateway/CMakeFiles/aws-cpp-sdk-apigateway.dir/source/model/CacheClusterStatus.cpp.o
[  1%] Building CXX object aws-cpp-sdk-appsync/CMakeFiles/aws-cpp-sdk-appsync.dir/source/model/DeleteDataSourceRequest.cpp.o
[  1%] Building CXX object aws-cpp-sdk-AWSMigrationHub/CMakeFiles/aws-cpp-sdk-AWSMigrationHub.dir/source/model/DiscoveredResource.cpp.o
[  1%] Building CXX object aws-cpp-sdk-acm/CMakeFiles/aws-cpp-sdk-acm.dir/source/model/ImportCertificateRequest.cpp.o
[  1%] Building CXX object aws-cpp-sdk-application-autoscaling/CMakeFiles/aws-cpp-sdk-application-autoscaling.dir/source/model/MetricStatistic.cpp.o
building of '/nix/store/2bdynkkbl3333mb6r9h5fhagpl0i9b28-aws-sdk-cpp-1.4.24.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/2bdynkkbl3333mb6r9h5fhagpl0i9b28-aws-sdk-cpp-1.4.24.drv' failed
```
