From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sogo: Init at 4.0.8
Date: Fri, 09 Aug 2019 08:26:40 +0000
Message-ID: <65530.rc312376973@nixpkgs.nixlore.dev>
In-Reply-To: <65530.patch.37af0817bf43@nixpkgs.nixlore.dev>
References: <65530@nixpkgs.nixlore.dev> <65530.patch.37af0817bf43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65530#discussion_r312376973
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13365,6 +13366,8 @@ in
>  
>    sonic = callPackage ../development/libraries/sonic { };
>  
> +  sope = pkgs.callPackage ../development/libraries/sope { };

Can you make one commit per new package please?
