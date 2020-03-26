From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixiecore: init
Date: Thu, 26 Mar 2020 04:01:08 +0000
Message-ID: <83406.rc398305103@nixpkgs.nixlore.dev>
In-Reply-To: <83406.r381688358@nixpkgs.nixlore.dev>
References: <83406@nixpkgs.nixlore.dev> <83406.r381688358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83406#discussion_r398305103
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pixiecore/default.nix b/pkgs/tools/networking/pixiecore/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  modSha256 = "1waqaglm6f9zy5296z309ppkck2vmydhk9gjnxrgzmhqld5lcq4f";
> +  subPackages = [ "cmd/pixiecore" ];
> +
> +  meta = {
> +    description = "A tool to manage network booting of machines";
> +    homepage = "https://github.com/danderson/netboot/tree/master/pixiecore";
> +    license =  stdenv.lib.licenses.asl20;
> +    maintainers = with stdenv.lib.maintainers; [ bbigras ];

Hi! Pixiecore author here :)

You can add me as a maintainer as well (`danderson`, already in maintainers list), to increase bus factor.
