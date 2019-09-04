From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: 8.9.9 -> 8.10.17
Date: Wed, 04 Sep 2019 08:47:37 +0000
Message-ID: <68067.rc320642501@nixpkgs.nixlore.dev>
In-Reply-To: <68067.patch.3bae6c2b52c7@nixpkgs.nixlore.dev>
References: <68067@nixpkgs.nixlore.dev> <68067.patch.3bae6c2b52c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68067#discussion_r320642501
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libphonenumber/default.nix b/pkgs/development/libraries/libphonenumber/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchFromGitHub, cmake, gmock, boost, pkgconfig, protobuf, icu }:
>  
>  let
> -  version = "8.9.9";
> +  version = "8.10.17";
>  in
>  stdenv.mkDerivation {
>    name = "phonenumber-${version}";

while we're at it
```suggestion
  pname = "phonenumber";
  version = "8.10.17";
```
