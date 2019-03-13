From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdfminer: 20170720 -> 20181108
Date: Wed, 13 Mar 2019 01:38:20 +0000
Message-ID: <57556.rc264947531@nixpkgs.nixlore.dev>
In-Reply-To: <57556.rc264946764@nixpkgs.nixlore.dev>
References: <57556@nixpkgs.nixlore.dev> <57556.rc264946764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57556#discussion_r264947531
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

That's what I just realized on irc... :(
