From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.5.17 -> 1.6.20
Date: Tue, 16 Oct 2018 12:37:22 +0000
Message-ID: <48553.c430220608@nixpkgs.nixlore.dev>
In-Reply-To: <48553@nixpkgs.nixlore.dev>
References: <48553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48553#issuecomment-430220608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48553&attempt_id=373b0e5d-f703-4180-a161-d5bb3a3e22d9)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
[100%] Linking CXX executable aws-cpp-sdk-transfer-tests
[100%] Built target aws-cpp-sdk-transfer-tests
[100%] Built target aws-cpp-sdk-ec2
Scanning dependencies of target aws-cpp-sdk-ec2-integration-tests
[100%] Building CXX object aws-cpp-sdk-ec2-integration-tests/CMakeFiles/aws-cpp-sdk-ec2-integration-tests.dir/RunTests.cpp.o
[100%] Building CXX object aws-cpp-sdk-ec2-integration-tests/CMakeFiles/aws-cpp-sdk-ec2-integration-tests.dir/EC2Tests.cpp.o
[100%] Linking CXX executable aws-cpp-sdk-ec2-integration-tests
[100%] Built target aws-cpp-sdk-ec2-integration-tests
building of '/nix/store/15xl1gspwbvcgkfb327r3rpvc6zym9ac-aws-sdk-cpp-1.6.20.drv' timed out after 3600 seconds
error: build of '/nix/store/15xl1gspwbvcgkfb327r3rpvc6zym9ac-aws-sdk-cpp-1.6.20.drv' failed
```
