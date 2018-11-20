From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Tue, 20 Nov 2018 03:20:52 +0000
Message-ID: <50781.rc234857945@nixpkgs.nixlore.dev>
In-Reply-To: <50781.rc234778825@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev> <50781.rc234778825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#discussion_r234857945
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22593,11 +22593,12 @@ with pkgs;
>      terraform_0_10-full
>      terraform_0_11
>      terraform_0_11-full
> +    terraform_0_12

OK to delete some of the old ones. We ran into cases where TF was updating quickly and breaking backwards compat but certainly the oldest ones can be removed now. We're using 0.11 currently IIRC.
