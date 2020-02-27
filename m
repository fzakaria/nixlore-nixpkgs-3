From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Thu, 27 Feb 2020 02:44:29 +0000
Message-ID: <80808.rc384885522@nixpkgs.nixlore.dev>
In-Reply-To: <80808.rc383625389@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev> <80808.rc383625389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#discussion_r384885522
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -502,6 +502,8 @@ in {
>  
>    braintree = callPackage ../development/python-modules/braintree { };
>  
> +  breezy = callPackage ../development/python-modules/breezy { };

I've moved this postInstall to the expression itself
