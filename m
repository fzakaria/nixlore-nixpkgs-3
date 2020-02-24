From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.feedgenerator: 1.9 -> 1.9.1
Date: Mon, 24 Feb 2020 20:05:52 +0000
Message-ID: <80946.rc383486267@nixpkgs.nixlore.dev>
In-Reply-To: <80946.patch.e3faa716fdfe@nixpkgs.nixlore.dev>
References: <80946@nixpkgs.nixlore.dev> <80946.patch.e3faa716fdfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80946#discussion_r383486267
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feedgenerator/default.nix b/pkgs/development/python-modules/feedgenerator/default.nix
> @@ -17,7 +17,7 @@ buildPythonPackage rec {
>  
>    meta = with stdenv.lib; {
>      description = "Standalone version of django.utils.feedgenerator, compatible with Py3k";
> -    homepage = https://github.com/dmdm/feedgenerator-py3k.git;
> +    homepage = "https://github.com/dmdm/feedgenerator-py3k.git";
>      maintainers = with maintainers; [ ];

License information should probably be added.

https://github.com/getpelican/feedgenerator/blob/master/LICENSE
