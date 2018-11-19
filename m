From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Mon, 19 Nov 2018 21:33:24 +0000
Message-ID: <50781.rc234789402@nixpkgs.nixlore.dev>
In-Reply-To: <50781.rc234778825@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev> <50781.rc234778825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#discussion_r234789402
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22593,11 +22593,12 @@ with pkgs;
>      terraform_0_10-full
>      terraform_0_11
>      terraform_0_11-full
> +    terraform_0_12

actually even 0.10 should be safe to delete, there hasn't been any backward-incompatible changes in 0.11
