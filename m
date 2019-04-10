From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tahoe-lafs: 1.13.0 -> unstable-2019-04-08
Date: Wed, 10 Apr 2019 13:41:37 +0000
Message-ID: <59258.rc273964966@nixpkgs.nixlore.dev>
In-Reply-To: <59258.patch.def4f044c93c@nixpkgs.nixlore.dev>
References: <59258@nixpkgs.nixlore.dev> <59258.patch.def4f044c93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59258#discussion_r273964966
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
> @@ -1,65 +1,60 @@
> [...]
> -# some loss of functionality because of it.
> +{ fetchFromGitHub, lib, unzip, nettools, pythonPackages, texinfo, sqlite }:
>  
>  pythonPackages.buildPythonApplication rec {
> -  version = "1.13.0";
> +  version = "unstable-2019-04-08";
>    name = "tahoe-lafs-${version}";
>    namePrefix = "";

```suggestion
```
