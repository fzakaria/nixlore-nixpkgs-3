From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Feature/brother ql
Date: Wed, 08 Aug 2018 08:58:27 +0000
Message-ID: <44646.rc208506611@nixpkgs.nixlore.dev>
In-Reply-To: <44646.rc208416693@nixpkgs.nixlore.dev>
References: <44646@nixpkgs.nixlore.dev> <44646.rc208416693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44646#discussion_r208506611
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -232,6 +232,8 @@ in {
>  
>    breathe = callPackage ../development/python-modules/breathe { };
>  
> +  brother_ql = callPackage ../development/python-modules/brother_ql { };

It is a library and application. There is a brother_ql_web program that uses brother_ql as a dependency. It has however also some scripts to create labels.
