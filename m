From: "htr" <htr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-inventory: init at 0.7-pre
Date: Sat, 20 May 2017 13:37:30 +0000
Message-ID: <25801.rc117609727@nixpkgs.nixlore.dev>
In-Reply-To: <25801.rc117609224@nixpkgs.nixlore.dev>
References: <25801@nixpkgs.nixlore.dev> <25801.rc117609224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25801#discussion_r117609727
X-GitHub-Login: htr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-inventory/default.nix b/pkgs/applications/networking/cluster/terraform-inventory/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = {
> +    homepage = https://github.com/adammck/terraform-inventory;
> +    description = "Terraform state to ansible inventory adapter";
> +    platforms = stdenv.lib.platforms.all;
> +    license = stdenv.lib.licenses.mit;

yes, I can do that. Should I add myself to `lib/maintainers.nix` ?
