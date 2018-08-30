From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 4.1 -> 4.1.3
Date: Thu, 30 Aug 2018 12:28:40 +0000
Message-ID: <45777.c417301527@nixpkgs.nixlore.dev>
In-Reply-To: <45777@nixpkgs.nixlore.dev>
References: <45777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45777#issuecomment-417301527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45777&attempt_id=11aded5f-d8d5-499e-8ded-b71a53ad31b1)

Attempted: swift

Partial log (click to expand)
```
                 ^
Foundation/HTTPCookie.swift:271:18: note: use 'compactMap(_:)' instead
                .flatMap { Int(String($0)) }
                 ^~~~~~~
                 compactMap
ninja: build stopped: subcommand failed.
/build/src/swift/utils/build-script: fatal error: command terminated with a non-zero exit status 1, aborting
/build/src/swift/utils/build-script: fatal error: command terminated with a non-zero exit status 1, aborting
builder for '/nix/store/p7xv88dgqg7r6p3vf9bjbf7wnyra8pqh-swift-4.1.3.drv' failed with exit code 1
error: build of '/nix/store/p7xv88dgqg7r6p3vf9bjbf7wnyra8pqh-swift-4.1.3.drv' failed
```
