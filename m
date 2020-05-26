From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Tue, 26 May 2020 21:36:30 +0000
Message-ID: <88950.rc430721724@nixpkgs.nixlore.dev>
In-Reply-To: <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev> <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r430721724
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -54,25 +61,25 @@ let
> [...]
>  in stdenv.mkDerivation rec {
>    name = "ardour-${tag}";
>  
>    src = fetchgit {
>      url = "git://git.ardour.org/ardour/ardour.git";
> -    rev = "ae0dcdc0c5d13483271065c360e378202d20170a";
> -    sha256 = "0mla5lm51ryikc2rrk53max2m7a5ds6i1ai921l2h95wrha45nkr";
> +    rev = "360c81b815efe1e7b117ad6f96f8493f675d51bf";

```suggestion
    rev = version;
```
