From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box86: Migrate to by-name, modernize
Date: Fri, 01 Jan 2027 20:24:37 +0000
Message-ID: <610247.rc5118724747@nixpkgs.nixlore.dev>
In-Reply-To: <610247.rc5118692485@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev> <610247.rc5118692485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247#discussion_r5118724747
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101202437.eQrOX13G3-vs5v_b4f2AKv359QAjsGjL3kEzTHYXe8Q@z>

> diff --git a/pkgs/by-name/bo/box86/package.nix b/pkgs/by-name/bo/box86/package.nix
> @@ -7,20 +7,22 @@
> [...]
> -
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "box86";
>    version = "0.3.8";
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +

done
