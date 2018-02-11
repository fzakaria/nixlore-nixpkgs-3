From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] descent 1 & 2: use assets from gog.com with the dxx-rebirth project
Date: Sun, 11 Feb 2018 14:59:27 +0000
Message-ID: <34611.rc167437536@nixpkgs.nixlore.dev>
In-Reply-To: <34611.patch.e88284be2a69@nixpkgs.nixlore.dev>
References: <34611@nixpkgs.nixlore.dev> <34611.patch.e88284be2a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34611#discussion_r167437536
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -92,6 +92,10 @@ with pkgs;
>      { substitutions = { gnu_config = gnu-config;}; }
>      ../build-support/setup-hooks/update-autotools-gnu-config-scripts.sh;
>  
> +  gogUnpackHook = makeSetupHook

This takes a name parameter now, generally a friendly idea to use it.
