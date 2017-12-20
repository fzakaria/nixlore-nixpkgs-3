From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 12:27:17 +0000
Message-ID: <32866.rc158009978@nixpkgs.nixlore.dev>
In-Reply-To: <32866.rc157924734@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.rc157924734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r158009978
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16247,6 +16247,10 @@ with pkgs;
>  
>    opera = callPackage ../applications/networking/browsers/opera {};
>  
> +  orca = python3Packages.callPackage ../applications/misc/orca {
> +    yelp-tools = gnome3.yelp_tools;

I will replace the underscores in all the files by a script. This would save me manual work.
