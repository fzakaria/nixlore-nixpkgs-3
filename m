From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Mon, 19 Nov 2018 21:43:25 +0000
Message-ID: <50781.rc234792418@nixpkgs.nixlore.dev>
In-Reply-To: <50781.rc234778825@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev> <50781.rc234778825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#discussion_r234792418
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22593,11 +22593,12 @@ with pkgs;
>      terraform_0_10-full
>      terraform_0_11
>      terraform_0_11-full
> +    terraform_0_12

Agreed from my standpoint, I'd just make sure that @shlevy doesn't have some weird corner case because I do recall him saying he had a reason to keep the older one around.

The rest of the PR seems fine to me, thanks!
