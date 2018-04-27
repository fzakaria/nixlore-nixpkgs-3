From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: add C++ compiler support for distutils
Date: Fri, 27 Apr 2018 00:02:06 +0000
Message-ID: <39576.c384823920@nixpkgs.nixlore.dev>
In-Reply-To: <39576@nixpkgs.nixlore.dev>
References: <39576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39576#issuecomment-384823920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39576&attempt_id=56ad08b1-b456-4477-b3fa-d862b63f010d)

Attempted: python3

Partial log (click to expand)
```
/nix/store/7jsv3azj6gdxwscbq4h81b5s9lafvanc-Security-osx-10.9.5/Library/Frameworks/Security.framework/Headers/cssmtype.h:2023:3: note: 'CSSM_QUERY' has been explicitly marked deprecated here
} CSSM_QUERY DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_QUERY_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
  ^
In file included from DeviceOnHold.c:38:
In file included from ./SystemConfiguration.framework/Headers/SystemConfiguration.h:121:
In file included from ./SystemConfiguration.framework/Headers/SCPreferences.h:38:
In file included from /nix/store/7jsv3azj6gdxwscbq4h81b5s9lafvanc-Security-osx-10.9.5/Library/Frameworks/Security.framework/Headers/Security.h:42:
building of '/nix/store/f0kppx79iwfxvvpjm133bxnv3fbrilaa-configd-osx-10.8.5.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/q19y11kzv19fwfn30zdsrs1l2rwqs98k-python3-3.6.5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/q19y11kzv19fwfn30zdsrs1l2rwqs98k-python3-3.6.5.drv' failed
```
