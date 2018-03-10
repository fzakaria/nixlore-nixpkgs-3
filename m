From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mono/fixes
Date: Sat, 10 Mar 2018 22:23:25 +0000
Message-ID: <36711.rc173636967@nixpkgs.nixlore.dev>
In-Reply-To: <36711.patch.f2b1261ee13b@nixpkgs.nixlore.dev>
References: <36711@nixpkgs.nixlore.dev> <36711.patch.f2b1261ee13b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36711#discussion_r173636967
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6576,18 +6576,16 @@ with pkgs;
>  
>    mlton = callPackage ../development/compilers/mlton { };
>  
> -  mono = mono40;
> +  mono = mono4;
> +
> +  mono4 = mono40;

How about `mono = mono48`? I am pretty sure there have been several fixed security issues in the 4.x series.
