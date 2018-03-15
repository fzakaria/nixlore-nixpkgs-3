From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.7 -> 2.9.8
Date: Thu, 15 Mar 2018 04:41:05 +0000
Message-ID: <37058.c373258952@nixpkgs.nixlore.dev>
In-Reply-To: <37058@nixpkgs.nixlore.dev>
References: <37058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37058#issuecomment-373258952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37058&attempt_id=de945e54-9a7b-457e-8bf4-d3688915e57a)

Attempted: libxml2

Partial log (click to expand)
```
In file included from ./SystemConfiguration.framework/Headers/SystemConfiguration.h:121:
In file included from ./SystemConfiguration.framework/Headers/SCPreferences.h:38:
In file included from /nix/store/6spfsd5gpvmzk6kawr2x68a4q7by76jl-Security-osx-10.9.5/Library/Frameworks/Security.framework/Headers/Security.h:42:
/nix/store/6spfsd5gpvmzk6kawr2x68a4q7by76jl-Security-osx-10.9.5/Library/Frameworks/Security.framework/Headers/mds.h:68:16: warning: 'CSSM_DB_RECORD_ATTRIBUTE_DATA' is deprecated: first deprecated in macOS 10.7 [-Wdeprecated-declarations]
         const CSSM_DB_RECORD_ATTRIBUTE_DATA *Attributes,
               ^
building of '/nix/store/jw39lii0c9i9qsm4zw75x592lrhbha52-configd-osx-10.8.5.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/kgi3xnxbzyf2pr4sg4q79b5q1rsyk0sl-python-2.7.14.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4yh6bl4hladgknl1lxpgf4hsbgh3wpk8-libxml2-2.9.8.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/4yh6bl4hladgknl1lxpgf4hsbgh3wpk8-libxml2-2.9.8.drv' failed
```
