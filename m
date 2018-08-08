From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Feature/brother ql
Date: Wed, 08 Aug 2018 09:00:17 +0000
Message-ID: <44646.rc208507156@nixpkgs.nixlore.dev>
In-Reply-To: <44646.rc208416693@nixpkgs.nixlore.dev>
References: <44646@nixpkgs.nixlore.dev> <44646.rc208416693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44646#discussion_r208507156
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -232,6 +232,8 @@ in {
>  
>    breathe = callPackage ../development/python-modules/breathe { };
>  
> +  brother_ql = callPackage ../development/python-modules/brother_ql { };

Okay, then it belongs into `pythonPackages`.
