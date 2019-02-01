From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: 1.28 -> 1.29
Date: Fri, 01 Feb 2019 16:34:44 +0000
Message-ID: <55051.rc253115193@nixpkgs.nixlore.dev>
In-Reply-To: <55051.rc253107880@nixpkgs.nixlore.dev>
References: <55051@nixpkgs.nixlore.dev> <55051.rc253107880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55051#discussion_r253115193
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8701,7 +8701,9 @@ in
>  
>    grail = callPackage ../development/libraries/grail { };
>  
> -  gtk-doc = callPackage ../development/tools/documentation/gtk-doc { };
> +  gtk-doc = callPackage ../development/tools/documentation/gtk-doc {
> +    python = python3;

Sure. I'll push a fix.
