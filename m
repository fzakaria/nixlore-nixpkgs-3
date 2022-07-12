From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dj-static: init at 0.0.6
Date: Tue, 12 Jul 2022 14:39:51 +0000
Message-ID: <64527.rc919056572@nixpkgs.nixlore.dev>
In-Reply-To: <64527.patch.058d3eb15b22@nixpkgs.nixlore.dev>
References: <64527@nixpkgs.nixlore.dev> <64527.patch.058d3eb15b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64527#discussion_r919056572
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2464,16 +2464,18 @@ in {
> [...]
> +  djmail = callPackage ../development/python-modules/djmail { };
> +
>    dj-database-url = callPackage ../development/python-modules/dj-database-url { };
>  
>    dj-email-url = callPackage ../development/python-modules/dj-email-url { };
>  
> -  djmail = callPackage ../development/python-modules/djmail { };
> -

These two hunks should be reverted.
