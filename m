From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hangups 0.4.5
Date: Fri, 03 Aug 2018 22:09:03 +0000
Message-ID: <44425.rc207678862@nixpkgs.nixlore.dev>
In-Reply-To: <44425.patch.8c41349aaa41@nixpkgs.nixlore.dev>
References: <44425@nixpkgs.nixlore.dev> <44425.patch.8c41349aaa41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44425#discussion_r207678862
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2287,7 +2287,7 @@ in {
>    });
>  
>    elasticsearch-curator = callPackage ../development/python-modules/elasticsearch-curator { };
> -
> +

remove this whitespace change
