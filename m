From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Thu, 13 Jun 2019 21:34:54 +0000
Message-ID: <62113.rc293586195@nixpkgs.nixlore.dev>
In-Reply-To: <62113.patch.8f74cbd36317@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.patch.8f74cbd36317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r293586195
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24181,4 +24181,6 @@ in
>  
>    dapper = callPackage ../development/tools/dapper { };
>  
> +  pixiecore = callPackage ../tools/networking/pixiecore {};

This is not the right place, it should go under the `### TOOLS` heading (a good trick is to grep for `tools/networking` and place it close to a match)
