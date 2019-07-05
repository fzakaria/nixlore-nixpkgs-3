From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 06:58:36 +0000
Message-ID: <64319.rc300561604@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc300513505@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc300513505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300561604
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23051,6 +23051,8 @@ in
>  
>    ns-3 = callPackage ../development/libraries/science/networking/ns3 { };
>  
> +  cling = callPackage ../applications/science/misc/root/cling.nix { };

`pkgs/development/interpreters` sounds good to me.
