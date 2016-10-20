From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Tensorflowcudnn
Date: Thu, 20 Oct 2016 14:23:17 +0000
Message-ID: <19701.rc84293634@nixpkgs.nixlore.dev>
In-Reply-To: <19701.patch.e407b9f01826@nixpkgs.nixlore.dev>
References: <19701@nixpkgs.nixlore.dev> <19701.patch.e407b9f01826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19701#discussion_r84293634
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1027,11 +1027,11 @@ in modules // {
>    } else null;
>  
>    funcsigs = buildPythonPackage rec {
> -    name = "funcsigs-0.4";
> +    name = "funcsigs-1.0.2";

this might break a lot of packages
