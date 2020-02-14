From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mscgen: change platforms to 'all' after successful compile on macOS
Date: Fri, 14 Feb 2020 04:33:46 +0000
Message-ID: <79996.rc379246993@nixpkgs.nixlore.dev>
In-Reply-To: <79996.patch.58a0cab845cb@nixpkgs.nixlore.dev>
References: <79996@nixpkgs.nixlore.dev> <79996.patch.58a0cab845cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79996#discussion_r379246993
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mscgen/default.nix b/pkgs/tools/graphics/mscgen/default.nix
> @@ -37,7 +37,7 @@ stdenv.mkDerivation {
>        printing.
>      '';
>  
> -    platforms = stdenv.lib.platforms.linux;
> +    platforms = stdenv.lib.platforms.all;

```suggestion
    platforms = stdenv.lib.platforms.unix;
```
