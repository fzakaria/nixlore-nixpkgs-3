From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Thu, 27 Feb 2020 15:58:04 +0000
Message-ID: <80808.rc385201329@nixpkgs.nixlore.dev>
In-Reply-To: <80808.rc383625389@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev> <80808.rc383625389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#discussion_r385201329
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -502,6 +502,8 @@ in {
>  
>    braintree = callPackage ../development/python-modules/braintree { };
>  
> +  breezy = callPackage ../development/python-modules/breezy { };

Perfect.
