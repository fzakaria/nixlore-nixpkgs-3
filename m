From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sky: init at 2.1.7369
Date: Mon, 26 Nov 2018 09:18:10 +0000
Message-ID: <50911.rc236172184@nixpkgs.nixlore.dev>
In-Reply-To: <50911.patch.d179e6d22cf4@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev> <50911.patch.d179e6d22cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911#discussion_r236172184
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5042,6 +5042,8 @@ with pkgs;
>  
>    sks = callPackage ../servers/sks { inherit (ocamlPackages_4_02) ocaml camlp4; };
>  
> +  sky = callPackage ../applications/networking/instant-messengers/sky { };

This needs to be further down in the `### APPLICATIONS` section.
I'd say between `shogun` and `smplayer`
