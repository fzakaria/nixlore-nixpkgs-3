From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-directory-studio: init at 2.0.0.v20170904-M13
Date: Wed, 20 Dec 2017 01:52:01 +0000
Message-ID: <32849.rc157921492@nixpkgs.nixlore.dev>
In-Reply-To: <32849.patch.f01874ef1d38@nixpkgs.nixlore.dev>
References: <32849@nixpkgs.nixlore.dev> <32849.patch.f01874ef1d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32849#discussion_r157921492
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13965,6 +13965,8 @@ with pkgs;
>  
>    ao = callPackage ../applications/graphics/ao {};
>  
> +  apache-directory-studio = callPackage ../applications/misc/apache-directory-studio {};

It seems to belong to `applications/networking`.
