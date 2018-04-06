From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] ns-3: init at 28.0
Date: Fri, 06 Apr 2018 02:21:15 +0000
Message-ID: <31346.rc179646580@nixpkgs.nixlore.dev>
In-Reply-To: <31346.rc152651852@nixpkgs.nixlore.dev>
References: <31346@nixpkgs.nixlore.dev> <31346.rc152651852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31346#discussion_r179646580
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19014,6 +19014,10 @@ with pkgs;
>  
>    megam = callPackage ../applications/science/misc/megam { };
>  
> +  ns-3 = callPackage ../development/libraries/science/networking/ns3 {
> +    python=python3;

I tend to force python3 wherever I can't but ok I fixed it.
