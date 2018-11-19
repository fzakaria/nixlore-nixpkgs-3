From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Terraform 0.12.0-alpha2
Date: Mon, 19 Nov 2018 21:13:02 +0000
Message-ID: <50781.rc234783280@nixpkgs.nixlore.dev>
In-Reply-To: <50781.rc234778825@nixpkgs.nixlore.dev>
References: <50781@nixpkgs.nixlore.dev> <50781.rc234778825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50781#discussion_r234783280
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

I agree. Since 0.12 is actually functionally different we'll probably want to keep 0.11 around for a while after the fact, but the earlier ones are probably disposable. I do remember @shlevy having some use case for even earlier versions but I don't know if he still does.
