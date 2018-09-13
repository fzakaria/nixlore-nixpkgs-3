From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quantum-espresso, siesta init packages for density functional theory calculations
Date: Thu, 13 Sep 2018 22:30:39 +0000
Message-ID: <46583.rc217553959@nixpkgs.nixlore.dev>
In-Reply-To: <46583.patch.a2bc529f224b@nixpkgs.nixlore.dev>
References: <46583@nixpkgs.nixlore.dev> <46583.patch.a2bc529f224b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46583#discussion_r217553959
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20831,6 +20831,23 @@ with pkgs;
>  
>    zn_poly = callPackage ../development/libraries/science/math/zn_poly { };
>  
> +  ### SCIENCE/MATERIAL-SCIENCE

Would you mind putting both packages into the category"science/chemistry"? There are already some electronic structure/DFT codes in that category.
