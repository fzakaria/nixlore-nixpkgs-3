From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Sun, 23 Feb 2020 21:52:16 +0000
Message-ID: <80808.rc383041762@nixpkgs.nixlore.dev>
In-Reply-To: <80808.rc382931292@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev> <80808.rc382931292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#discussion_r383041762
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -817,10 +819,16 @@ in {
> [...]
>  
> +  launchpadlib = callPackage ../development/python-modules/launchpadlib { };
> +
>    lazr_config = callPackage ../development/python-modules/lazr/config.nix { };
>  
>    lazr_delegates = callPackage ../development/python-modules/lazr/delegates.nix { };
>  
> +  lazr_restfulclient = callPackage ../development/python-modules/lazr/restfulclient.nix { };

Fixed, thanks!
