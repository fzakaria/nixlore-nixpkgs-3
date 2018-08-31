From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hangups 0.4.5
Date: Fri, 31 Aug 2018 13:06:35 +0000
Message-ID: <44425.rc214346933@nixpkgs.nixlore.dev>
In-Reply-To: <44425.patch.8c41349aaa41@nixpkgs.nixlore.dev>
References: <44425@nixpkgs.nixlore.dev> <44425.patch.8c41349aaa41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44425#discussion_r214346933
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11845,6 +11845,10 @@ in {
>  
>    readme_renderer = callPackage ../development/python-modules/readme_renderer { };
>  
> +  readlike = callPackage ../development/python-modules/readlike { };
> +
> +  ReParser = callPackage ../development/python-modules/ReParser { };

Please use `reparser`, also for the directory name: https://github.com/NixOS/nixpkgs/pull/45822
