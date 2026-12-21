From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 21 Dec 2026 21:16:15 +0000
Message-ID: <432632.rc5008056591@nixpkgs.nixlore.dev>
In-Reply-To: <432632.rc5006608927@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev> <432632.rc5006608927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r5008056591
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
> @@ -86,15 +101,87 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    updateScript = nix-update-script { };
> +  };
> 
>    meta = {
>      description = "Evaluation context for Rust";
>      homepage = "https://github.com/evcxr/evcxr";
> -    license = lib.licenses.asl20;
> +    changelog = "https://github.com/evcxr/evcxr/releases/tag/v${finalAttrs.version}";

done
