From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: master20151216 -> master20171130
Date: Sun, 13 May 2018 00:54:36 +0000
Message-ID: <40030.rc187786336@nixpkgs.nixlore.dev>
In-Reply-To: <40030.rc186960457@nixpkgs.nixlore.dev>
References: <40030@nixpkgs.nixlore.dev> <40030.rc186960457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40030#discussion_r187786336
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sunxi-tools/default.nix b/pkgs/development/tools/sunxi-tools/default.nix
> @@ -1,25 +1,25 @@
> [...]
> -    make all misc
> +    make tools misc
>    '';
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp bin2fex fex2bin phoenix_info sunxi-bootinfo sunxi-fel sunxi-fexc sunxi-nand-part sunxi-pio $out/bin
> +    cp bin2fex fex2bin phoenix_info sunxi-bootinfo sunxi-fel sunxi-fexc sunxi-nand-image-builder sunxi-nand-part sunxi-pio $out/bin

Yeah it does. 714aff4004cbd8396624f798a485f2d724d1233c
