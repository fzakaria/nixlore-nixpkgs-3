From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infamousPlugins: init at 0.2.03
Date: Fri, 02 Feb 2018 18:37:48 +0000
Message-ID: <34522.rc165724293@nixpkgs.nixlore.dev>
In-Reply-To: <34522.patch.2e8d620f047d@nixpkgs.nixlore.dev>
References: <34522@nixpkgs.nixlore.dev> <34522.patch.2e8d620f047d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34522#discussion_r165724293
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2846,6 +2846,8 @@ with pkgs;
>  
>    inform7 = callPackage ../development/compilers/inform7 { };
>  
> +infamousPlugins = callPackage ../applications/audio/infamousPlugins { };

indentation off
