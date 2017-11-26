From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: Install pkg-config definitions with -dev package
Date: Sun, 26 Nov 2017 13:32:42 +0000
Message-ID: <32064.rc153070419@nixpkgs.nixlore.dev>
In-Reply-To: <32064.patch.ffde4cefde32@nixpkgs.nixlore.dev>
References: <32064@nixpkgs.nixlore.dev> <32064.patch.ffde4cefde32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32064#discussion_r153070419
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -56,6 +56,11 @@ stdenv.mkDerivation {
>      echo ""
>    '';
>  
> +  postInstall =
> +    ''

Could you keep the string syntax consistent with the one above?
