From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: 2018.10.06 -> 2019.01.01
Date: Thu, 18 Jun 2020 13:34:30 +0000
Message-ID: <85576.rc442229562@nixpkgs.nixlore.dev>
In-Reply-To: <85576.patch.37d231adfebe@nixpkgs.nixlore.dev>
References: <85576@nixpkgs.nixlore.dev> <85576.patch.37d231adfebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85576#discussion_r442229562
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gargoyle/default.nix b/pkgs/games/gargoyle/default.nix
> @@ -20,13 +20,13 @@ let
>  in
>  
>  stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```
