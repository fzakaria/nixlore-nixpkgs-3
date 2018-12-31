From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wings3d: 1.5.4 -> 2.2.1
Date: Mon, 31 Dec 2018 15:19:46 +0000
Message-ID: <53078.rc244593619@nixpkgs.nixlore.dev>
In-Reply-To: <53078.rc244550141@nixpkgs.nixlore.dev>
References: <53078@nixpkgs.nixlore.dev> <53078.rc244550141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53078#discussion_r244593619
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9649,8 +9649,6 @@ in
>  
>    epoxy = callPackage ../development/libraries/epoxy {};
>  
> -  esdl = callPackage ../development/libraries/esdl { };

Oh I guess it's fine then. The warning would have to be at this very line, `esdl = throw "esdl is a legacy library, use wx instead"`
