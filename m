From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix 8 python packages in python-unstable
Date: Wed, 17 Jul 2019 01:21:56 +0000
Message-ID: <64952.rc304186410@nixpkgs.nixlore.dev>
In-Reply-To: <64952.patch.bf5407923048@nixpkgs.nixlore.dev>
References: <64952@nixpkgs.nixlore.dev> <64952.patch.bf5407923048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64952#discussion_r304186410
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
> @@ -1,31 +1,51 @@
> [...]
>    pname = "jsonschema";
> -  version = "2.6.0";
> +  version = "3.0.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "00kf3zmpp9ya4sydffpifn0j0mzm342a2vzh82p6r0vh10cg7xbg";
> +    sha256 = "0c0a81564f181de3212efa2d17de1910f8732fa1b71c42266d983cd74304e20d";

I think @FRidh and the lot converged on python packages using the base32 hash
