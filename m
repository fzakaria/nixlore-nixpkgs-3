From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: add include for <functional> (#35689)
Date: Tue, 27 Feb 2018 05:00:12 +0000
Message-ID: <35695.c368748006@nixpkgs.nixlore.dev>
In-Reply-To: <35695@nixpkgs.nixlore.dev>
References: <35695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35695#issuecomment-368748006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35695&attempt_id=ccac9a72-ab80-4680-86ae-609791f843e6)

Partial log (click to expand)
```
Compile Swift Module 'BuildTests' (3 sources)
Compile Swift Module 'BasicTests' (36 sources)
Compile Swift Module 'BasicPerformanceTests' (6 sources)
Compile Swift Module 'SwiftPMPackageTests' (1 sources)
Linking /tmp/nix-build-swift-4.0.3.drv-0/build/buildbot_linux/swiftpm-linux-x86_64/x86_64-unknown-linux/release/SwiftPMPackageTests.xctest
--- Installing swift ---
+ env DESTDIR=/tmp/nix-build-swift-4.0.3.drv-0/install/ /nix/store/9bhialxbn35a1vlgjbvn6nwjgs54cl19-cmake-3.10.2/bin/cmake --build /tmp/nix-build-swift-4.0.3.drv-0/build/buildbot_linux/swift-linux-x86_64 -- install
[1/53] Linking CXX shared library lib/libsourcekitdInProc.so
building of ‘/nix/store/g9aq2lm6hpmnvf94r6r2bvl2w9mlr7bb-swift-4.0.3.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/g9aq2lm6hpmnvf94r6r2bvl2w9mlr7bb-swift-4.0.3.drv’ failed
```
