From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpng: 1.6.35 -> 1.6.36, license v2
Date: Sat, 29 Dec 2018 20:20:16 +0000
Message-ID: <51447.rc244507822@nixpkgs.nixlore.dev>
In-Reply-To: <51447.rc238263492@nixpkgs.nixlore.dev>
References: <51447@nixpkgs.nixlore.dev> <51447.rc238263492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51447#discussion_r244507822
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -442,6 +442,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
>      fullName = "libpng License";
>    };
>  
> +  libpng2 = {
> +    fullName = "libpng License v2"; # 1.6.36+
> +    inherit (libpng) url;

Well the SPDX page itself links to http://www.libpng.org/pub/png/src/libpng-LICENSE.txt , but you're right the libpng spdx identifier as-is seems incorrect for now.  Bah.

I'll bump to point to the license directly? Coming shortly...
