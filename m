From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 24 Sep 2019 18:26:19 +0000
Message-ID: <53416.rc327768075@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc322154535@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc322154535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r327768075
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2920,6 +2924,8 @@ in {
>  
>    django-sampledatahelper = callPackage ../development/python-modules/django-sampledatahelper { };
>  
> +	django-versatileimagefield = callPackage ../development/python-modules/django-versatileimagefield  { };

fixed
