From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Tue, 26 May 2020 21:36:21 +0000
Message-ID: <88950.rc430721662@nixpkgs.nixlore.dev>
In-Reply-To: <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev> <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r430721662
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -54,25 +61,25 @@ let
>    # "git describe" when _not_ on an annotated tag(!): MAJOR.MINOR-REV-HASH.
>  
>    # Version to build.
> -  tag = "5.12";
> +  tag = "6.0";
>  in stdenv.mkDerivation rec {
>    name = "ardour-${tag}";

```suggestion
  pname = "ardour";
  version = "6.0";
```
