From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-idris-package: add ipkgName
Date: Tue, 18 Sep 2018 08:37:41 +0000
Message-ID: <43735.rc218343187@nixpkgs.nixlore.dev>
In-Reply-To: <43735.rc218309746@nixpkgs.nixlore.dev>
References: <43735@nixpkgs.nixlore.dev> <43735.rc218309746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43735#discussion_r218343187
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/jheiling-extras.nix b/pkgs/development/idris-modules/jheiling-extras.nix
> @@ -7,6 +7,7 @@ build-idris-package  {
>    name = "extras";
>    version = "2018-03-06";
>  
> +  ipkgName = "extras";

indeed, overlooked that one, fixed
