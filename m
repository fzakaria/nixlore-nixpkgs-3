From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pg_tmp, ephemeralpg: fix on darwin and merge
Date: Wed, 16 Jan 2019 12:21:58 +0000
Message-ID: <53995.rc248259741@nixpkgs.nixlore.dev>
In-Reply-To: <53995.rc247993253@nixpkgs.nixlore.dev>
References: <53995@nixpkgs.nixlore.dev> <53995.rc247993253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53995#discussion_r248259741
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11993,7 +11993,7 @@ in
>  
>    pg_similarity = callPackage ../servers/sql/postgresql/pg_similarity {};
>  
> -  pg_tmp = callPackage ../development/tools/database/pg_tmp { };
> +  pg_tmp = ephemeralpg;

:+1:
