From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Newtonsoft.Json: 6.0.8 -> 11.0.2
Date: Fri, 14 Sep 2018 23:32:04 +0000
Message-ID: <46679.c421509963@nixpkgs.nixlore.dev>
In-Reply-To: <46679@nixpkgs.nixlore.dev>
References: <46679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46679#issuecomment-421509963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46679&attempt_id=0f4ed7d0-cfdb-4258-ae74-2e4509efd956)

Attempted: dotnetPackages.NewtonsoftJson

The following builds were skipped because they don't evaluate on x86_64-darwin: openra

Partial log (click to expand)
```
'package/services' -> '/nix/store/13dv0fh294x139j3xjs67f8p2nmpv9by-Newtonsoft.Json-11.0.2/lib/dotnet/Newtonsoft.Json/package/services'
'package/services/metadata' -> '/nix/store/13dv0fh294x139j3xjs67f8p2nmpv9by-Newtonsoft.Json-11.0.2/lib/dotnet/Newtonsoft.Json/package/services/metadata'
'package/services/metadata/core-properties' -> '/nix/store/13dv0fh294x139j3xjs67f8p2nmpv9by-Newtonsoft.Json-11.0.2/lib/dotnet/Newtonsoft.Json/package/services/metadata/core-properties'
'package/services/metadata/core-properties/620e2bc63eca44f08a90b7f8a29c7d5e.psmdcp' -> '/nix/store/13dv0fh294x139j3xjs67f8p2nmpv9by-Newtonsoft.Json-11.0.2/lib/dotnet/Newtonsoft.Json/package/services/metadata/core-properties/620e2bc63eca44f08a90b7f8a29c7d5e.psmdcp'
/nix/store/13dv0fh294x139j3xjs67f8p2nmpv9by-Newtonsoft.Json-11.0.2 /private/tmp/nix-build-Newtonsoft.Json-11.0.2.drv-0
/private/tmp/nix-build-Newtonsoft.Json-11.0.2.drv-0
glibPreFixupPhase
post-installation fixup
patching script interpreter paths in /nix/store/13dv0fh294x139j3xjs67f8p2nmpv9by-Newtonsoft.Json-11.0.2
/nix/store/13dv0fh294x139j3xjs67f8p2nmpv9by-Newtonsoft.Json-11.0.2
```
