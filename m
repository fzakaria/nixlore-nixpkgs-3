From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: nethack-x11 package created
Date: Fri, 29 Jun 2018 16:29:33 +0000
Message-ID: <42766.rc199214626@nixpkgs.nixlore.dev>
In-Reply-To: <42766.rc199174793@nixpkgs.nixlore.dev>
References: <42766@nixpkgs.nixlore.dev> <42766.rc199174793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42766#discussion_r199214626
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19568,6 +19568,10 @@ with pkgs;
>  
>    nethack = callPackage ../games/nethack { };
>  
> +  nethack-x11 = nethack.override {

No -  I definitely think it's good to reuse the nethack expression - I just don't want it to go in all-packages.nix.
