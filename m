From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] hackagePackages.neuron: Fix build
Date: Fri, 08 May 2020 02:39:23 +0000
Message-ID: <87206.rc421903977@nixpkgs.nixlore.dev>
In-Reply-To: <87206.rc421884640@nixpkgs.nixlore.dev>
References: <87206@nixpkgs.nixlore.dev> <87206.rc421884640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87206#discussion_r421903977
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1514,4 +1514,28 @@ self: super: {
>      };
>    };
>  
> +  # hasn‘t bumped upper bounds
> +  which = doJailbreak super.which;

https://github.com/obsidiansystems/which/pull/6
