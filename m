From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Mon, 27 May 2019 12:20:31 +0000
Message-ID: <62113.rc287769342@nixpkgs.nixlore.dev>
In-Reply-To: <62113.patch.6ec21ea3d4ed@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.patch.6ec21ea3d4ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r287769342
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pixiecore/default.nix b/pkgs/tools/networking/pixiecore/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  # TODO: add metadata https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
> +  meta = {
> +    description = "A tool to manage network booting of machines";
> +    homepage = "https://github.com/danderson/netboot/tree/master/pixiecore";
> +    license =  stdenv.lib.licenses.asl20;
> +    maintainers = [ "Rauno Väli rauno@oyenetwork.com" ];

you should add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix and reference the attribute then here
