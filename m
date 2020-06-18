From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: 2018.10.06 -> 2019.01.01
Date: Thu, 18 Jun 2020 13:33:50 +0000
Message-ID: <85576.rc442229122@nixpkgs.nixlore.dev>
In-Reply-To: <85576.patch.37d231adfebe@nixpkgs.nixlore.dev>
References: <85576@nixpkgs.nixlore.dev> <85576.patch.37d231adfebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85576#discussion_r442229122
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gargoyle/default.nix b/pkgs/games/gargoyle/default.nix
> @@ -20,13 +20,13 @@ let
>  in
>  
>  stdenv.mkDerivation {
> -  name = "gargoyle-2018-10-06";
> +  name = "gargoyle-2019-01-01";

```suggestion
  pname = "gargoyle";
  version = "2019.1.1";
```

I checked the revision and it actually seems to respond to the tag `2019.1.1`, so it seems to be better to use that as the release. Besides that the release date was Nov 18, 2019  ;).

This change is also a good excuse to switch to the newer `pname`/`version` convention.
