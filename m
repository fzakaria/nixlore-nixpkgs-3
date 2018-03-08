From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperftools: 2.6.1 -> 2.6.3
Date: Thu, 08 Mar 2018 22:04:43 +0000
Message-ID: <36572.c371640389@nixpkgs.nixlore.dev>
In-Reply-To: <36572@nixpkgs.nixlore.dev>
References: <36572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36572#issuecomment-371640389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36572&attempt_id=4eca498c-241b-47d6-8657-14fe0c19aae6)

Partial log (click to expand)
```
In file included from ./src/base/commandlineflags.h:56:
./src/base/basictypes.h:311:9: warning: '_dyld_present' is deprecated: first deprecated in macOS 10.5 [-Wdeprecated-declarations]
    if (_dyld_present()) {
        ^
/nix/store/lvbg3qxa84bck05k425mj5n4hxx2n60n-Libsystem-osx-10.11.6/include/mach-o/dyld.h:230:13: note: '_dyld_present' has been explicitly marked deprecated here
extern bool _dyld_present(void)                                                              __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1,__MAC_10_5,__IPHONE_NA,__IPHONE_NA);
            ^
1 warning generated.
builder for '/nix/store/4q0f8q3qcanc8zm986mhxqnwlm471nlq-gperftools-2.6.3.drv' failed with exit code 2
error: build of '/nix/store/4q0f8q3qcanc8zm986mhxqnwlm471nlq-gperftools-2.6.3.drv' failed
```
