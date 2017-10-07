From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flat-plat: 20170917 -> 20171005 and renamed to materia-theme
Date: Sat, 07 Oct 2017 09:35:55 +0000
Message-ID: <30175.rc143327072@nixpkgs.nixlore.dev>
In-Reply-To: <30175.patch.4afb28a89295@nixpkgs.nixlore.dev>
References: <30175@nixpkgs.nixlore.dev> <30175.patch.4afb28a89295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30175#discussion_r143327072
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19078,6 +19076,8 @@ with pkgs;
>  
>    martyr = callPackage ../development/libraries/martyr { };
>  
> +  materia-theme = callPackage ../misc/themes/materia-theme { };

Is this worth an entry in `pkgs/top-level/aliases.nix` or would consider it a new project now?
