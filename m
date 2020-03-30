From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fcmaes: init at 0.9.5.7
Date: Mon, 30 Mar 2020 17:00:57 +0000
Message-ID: <83787.rc400349592@nixpkgs.nixlore.dev>
In-Reply-To: <83787.patch.26fb98c1e34e@nixpkgs.nixlore.dev>
References: <83787@nixpkgs.nixlore.dev> <83787.patch.26fb98c1e34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83787#discussion_r400349592
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -687,6 +687,8 @@ in {
>  
>    favicon = callPackage ../development/python-modules/favicon {  };
>  
> +  fcmaes = callPackage ../development/python-modules/fcmaes { };

I think there's more f... packages later on, I think this high up in the list is for a specific class of packages. Can't remember what exactly. Search "  #" for section headers, I think.
