From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Fri, 30 Nov 2018 03:46:02 +0000
Message-ID: <47678.c443081415@nixpkgs.nixlore.dev>
In-Reply-To: <47678@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#issuecomment-443081415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47678&attempt_id=83bd3790-4a16-410b-ad9b-a9cd3a654b2c)

Attempted: xcbuild

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.dtrace, darwin.libpthread

Partial log (click to expand)
```
Call Stack (most recent call first):
  CMakeLists.txt:10 (project)


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/i7dr5xx4gn01s5vg7qcz62f04w0y2zjp-xcbuild-0.1.2-pre.drv' failed with exit code 1
cannot build derivation '/nix/store/kwbwqxsv85cca4vz47faiywmvdhsh115-xcodebuild-0.1.2-pre.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kwbwqxsv85cca4vz47faiywmvdhsh115-xcodebuild-0.1.2-pre.drv' failed
```
