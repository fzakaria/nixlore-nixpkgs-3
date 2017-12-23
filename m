From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ubootClearfog: add
Date: Sat, 23 Dec 2017 02:16:42 +0000
Message-ID: <32996.rc158574465@nixpkgs.nixlore.dev>
In-Reply-To: <32996.patch.f3239eda1c18@nixpkgs.nixlore.dev>
References: <32996@nixpkgs.nixlore.dev> <32996.patch.f3239eda1c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32996#discussion_r158574465
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -42,6 +42,8 @@ let
>        patchShebangs tools
>      '';
>  
> +    buildInputs = [ openssl ];

Belongs to `nativeBuildInputs`
