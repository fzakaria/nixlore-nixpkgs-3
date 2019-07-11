From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: 1.6.1 -> 1.7
Date: Thu, 11 Jul 2019 12:13:22 +0000
Message-ID: <64614.rc302509133@nixpkgs.nixlore.dev>
In-Reply-To: <64614.rc302508801@nixpkgs.nixlore.dev>
References: <64614@nixpkgs.nixlore.dev> <64614.rc302508801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64614#discussion_r302509133
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/gocryptfs/default.nix b/pkgs/tools/filesystems/gocryptfs/default.nix
> @@ -2,7 +2,7 @@
>  { stdenv, buildGoPackage, fetchFromGitHub, openssl, pandoc, pkgconfig }:
>  
>  let
> -  version = "v1.6.1";
> +  version = "v1.7";

Then use

```
pname = "gocryptfs";
version = "1.7";
```

below.

###### when `pname` and `version` are present they are concatenated to make `name`.
