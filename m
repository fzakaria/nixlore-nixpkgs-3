From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: 2.5.11 -> 2.5.15
Date: Sat, 17 Mar 2018 08:43:22 +0000
Message-ID: <35663.rc175252092@nixpkgs.nixlore.dev>
In-Reply-To: <35663.rc172012545@nixpkgs.nixlore.dev>
References: <35663@nixpkgs.nixlore.dev> <35663.rc172012545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35663#discussion_r175252092
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gphoto2/default.nix b/pkgs/applications/misc/gphoto2/default.nix
> @@ -3,11 +3,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "gphoto2-2.5.11";
> +  name = "gphoto2-2.5.15";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/gphoto/${name}.tar.bz2";
> -    sha256 = "1sgr6rsvzzagcwhc8fxbnvz3k02wr2hab0vrbvcb04k5l3b48a1r";
> +    sha256 = "0xsa12k5fz49v8y4h3zahzr427a3ylxaf0k7hybrkp43g4i1lmxf";

Now it seems OK and we got the source into our binary cache, too.
