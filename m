From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rangev3: 2017-01-30 -> 0.3.5, build and run tests
Date: Thu, 01 Mar 2018 22:39:34 +0000
Message-ID: <36192.c369756068@nixpkgs.nixlore.dev>
In-Reply-To: <36192@nixpkgs.nixlore.dev>
References: <36192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36192#issuecomment-369756068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36192&attempt_id=13a8652b-61cf-4339-bf77-2b64d72b89dd)

Partial log (click to expand)
```
[ 66%] Building CXX object CMakeFiles/Telegram.dir/tmp/nix-build-telegram-desktop-1.2.6.drv-0/tdesktop/Telegram/SourceFiles/mtproto/connection_http.o
[ 66%] Building CXX object CMakeFiles/Telegram.dir/tmp/nix-build-telegram-desktop-1.2.6.drv-0/tdesktop/Telegram/SourceFiles/mtproto/connection_tcp.o
[ 66%] Building CXX object CMakeFiles/Telegram.dir/tmp/nix-build-telegram-desktop-1.2.6.drv-0/tdesktop/Telegram/SourceFiles/mtproto/core_types.o
[ 66%] Building CXX object CMakeFiles/Telegram.dir/tmp/nix-build-telegram-desktop-1.2.6.drv-0/tdesktop/Telegram/SourceFiles/mtproto/dcenter.o
[ 66%] Building CXX object CMakeFiles/Telegram.dir/tmp/nix-build-telegram-desktop-1.2.6.drv-0/tdesktop/Telegram/SourceFiles/mtproto/dc_options.o
[ 66%] Building CXX object CMakeFiles/Telegram.dir/tmp/nix-build-telegram-desktop-1.2.6.drv-0/tdesktop/Telegram/SourceFiles/mtproto/facade.o
[ 67%] Building CXX object CMakeFiles/Telegram.dir/tmp/nix-build-telegram-desktop-1.2.6.drv-0/tdesktop/Telegram/SourceFiles/mtproto/mtp_instance.o
[ 67%] Building CXX object CMakeFiles/Telegram.dir/tmp/nix-build-telegram-desktop-1.2.6.drv-0/tdesktop/Telegram/SourceFiles/mtproto/rsa_public_key.o
building of ‘/nix/store/wlm9djb8l09g9w3z9w9srfdpchmdjlm3-telegram-desktop-1.2.6.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/wlm9djb8l09g9w3z9w9srfdpchmdjlm3-telegram-desktop-1.2.6.drv’ failed
```
