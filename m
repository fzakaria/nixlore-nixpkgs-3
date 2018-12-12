From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] liberation fonts: updates
Date: Wed, 12 Dec 2018 21:41:55 +0000
Message-ID: <51331.rc241195671@nixpkgs.nixlore.dev>
In-Reply-To: <51331.patch.85506ebf3314@nixpkgs.nixlore.dev>
References: <51331@nixpkgs.nixlore.dev> <51331.patch.85506ebf3314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51331#discussion_r241195671
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15382,11 +15382,10 @@ with pkgs;
> [...]
> -    liberation_ttf_v1_from_source
> -    liberation_ttf_v1_binary
> -    liberation_ttf_v2_from_source
> -    liberation_ttf_v2_binary;
> -  liberation_ttf = liberation_ttf_v2_binary;
> +    liberation_ttf_v1
> +    liberation_ttf_v2
> +    ;

The placement of this semicolon is purposeful.
