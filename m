From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow1.3 dependencies
Date: Thu, 24 Aug 2017 11:55:52 +0000
Message-ID: <28530.rc134995006@nixpkgs.nixlore.dev>
In-Reply-To: <28530.patch.7d99f454be9a@nixpkgs.nixlore.dev>
References: <28530@nixpkgs.nixlore.dev> <28530.patch.7d99f454be9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28530#discussion_r134995006
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2089,6 +2089,8 @@ in {
>  
>    httpserver = callPackage ../development/python-modules/httpserver {};
>  
> +  bleach1_5 = callPackage ../development/python-modules/bleach/1.5.nix {};

we keep only one version of a package, not more. What do you need it for?
