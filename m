From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdfminer: 20170720 -> 20181108
Date: Wed, 13 Mar 2019 02:02:04 +0000
Message-ID: <57556.rc264951012@nixpkgs.nixlore.dev>
In-Reply-To: <57556.rc264946764@nixpkgs.nixlore.dev>
References: <57556@nixpkgs.nixlore.dev> <57556.rc264946764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57556#discussion_r264951012
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5330,6 +5330,8 @@ in {
>  
>    rubymarshal = callPackage ../development/python-modules/rubymarshal { };
>  
> +  ruffus = callPackage ../development/python-modules/ruffus { };

> > In the course of adding a new package
> 
> Just wanted to mention that if said package requires other deps that you need to package, you can do all of that in one pr.

Thanks, it does; and I wasn't sure how to do that and that makes it a lot easier to do than what I was going to... :)
