From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g933-utils: init at unstable-2019-08-04
Date: Thu, 16 Jul 2020 00:56:15 +0000
Message-ID: <85398.rc455447753@nixpkgs.nixlore.dev>
In-Reply-To: <85398.patch.0684065e76f5@nixpkgs.nixlore.dev>
References: <85398@nixpkgs.nixlore.dev> <85398.patch.0684065e76f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85398#discussion_r455447753
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19554,6 +19554,8 @@ in
>  
>    fte = callPackage ../applications/editors/fte { };
>  
> +  g933-utils = callPackage ../os-specific/linux/g933-utils { };

it's more of a `tools/misc` or `misc` in my opinion.
