From: "shnarazk" <shnarazk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadical: init at 1.2.1
Date: Sat, 04 Apr 2020 02:19:59 +0000
Message-ID: <83224.rc403410970@nixpkgs.nixlore.dev>
In-Reply-To: <83224.rc403244635@nixpkgs.nixlore.dev>
References: <83224@nixpkgs.nixlore.dev> <83224.rc403244635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83224#discussion_r403410970
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24734,6 +24734,8 @@ in
>  
>    lingeling = callPackage ../applications/science/logic/lingeling {};
>  
> +  cadical = callPackage ../applications/science/logic/cadical {};
> +

OK. I placed the line just before coqPackages in SCIENCE/LOGIC section.
