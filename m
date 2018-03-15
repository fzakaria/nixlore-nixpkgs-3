From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.7 -> 2.9.8
Date: Thu, 15 Mar 2018 05:04:48 +0000
Message-ID: <37058.c373261869@nixpkgs.nixlore.dev>
In-Reply-To: <37058@nixpkgs.nixlore.dev>
References: <37058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37058#issuecomment-373261869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37058&attempt_id=3ffd6260-857b-4651-88d4-abc957973f76)

Attempted: libxml2

Partial log (click to expand)
```
               ^
/nix/store/kjzll1zzkg8ls0vl26cch2nv80jlxspd-Security-osx-10.9.5/Library/Frameworks/Security.framework/Headers/cssmtype.h:583:3: note: 'CSSM_ACCESS_CREDENTIALS' has been explicitly marked deprecated here
} CSSM_ACCESS_CREDENTIALS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_ACCESS_CREDENTIALS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
  ^
In file included from DeviceOnHold.c:38:
In file included from ./SystemConfiguration.framework/Headers/SystemConfiguration.h:121:
building of '/nix/store/bmgmpvb34jkxjh06bvmjk14x1qw32y1r-configd-osx-10.8.5.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/ljn3bjqb1v3p4z8gdcdy6i47gl1m0f6l-python-2.7.14.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7a308rdbbpqkndx56l97cawil5gb786n-libxml2-2.9.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7a308rdbbpqkndx56l97cawil5gb786n-libxml2-2.9.8.drv' failed
```
