From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: 2.6.3 -> 2.7
Date: Fri, 08 Jun 2018 15:39:27 +0000
Message-ID: <41701.c395800724@nixpkgs.nixlore.dev>
In-Reply-To: <41701@nixpkgs.nixlore.dev>
References: <41701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41701#issuecomment-395800724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41701&attempt_id=32b3faa8-3e90-4832-889a-d9759c49b39b)

Attempted: gperftools

Partial log (click to expand)
```
In file included from ./src/base/commandlineflags.h:56:
./src/base/basictypes.h:311:9: warning: '_dyld_present' is deprecated: first deprecated in macOS 10.5 [-Wdeprecated-declarations]
    if (_dyld_present()) {
        ^
/nix/store/xn55wd7nimdi085kji54mrrqqnqvcasz-Libsystem-osx-10.11.6/include/mach-o/dyld.h:230:13: note: '_dyld_present' has been explicitly marked deprecated here
extern bool _dyld_present(void)                                                              __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1,__MAC_10_5,__IPHONE_NA,__IPHONE_NA);
            ^
1 warning generated.
builder for '/nix/store/r0ih229kkkdrf18inwx69sh9jjv3ykkc-gperftools-2.7.drv' failed with exit code 2
error: build of '/nix/store/r0ih229kkkdrf18inwx69sh9jjv3ykkc-gperftools-2.7.drv' failed
```
