From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Mon, 19 Nov 2018 20:57:46 +0000
Message-ID: <50781.rc234778825@nixpkgs.nixlore.dev>
In-Reply-To: <50781.patch.e28d3142a5ab@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev> <50781.patch.e28d3142a5ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#discussion_r234778825
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22593,11 +22593,12 @@ with pkgs;
>      terraform_0_10-full
>      terraform_0_11
>      terraform_0_11-full
> +    terraform_0_12

Adding new versions is fine, but what about removing old ones?
I don't see terraform maintaining previous releases so we should also limit the amounts of versions.
