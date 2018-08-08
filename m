From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: enable working, fix fixable, disable broken tests
Date: Wed, 08 Aug 2018 18:29:46 +0000
Message-ID: <44739.rc208688240@nixpkgs.nixlore.dev>
In-Reply-To: <44739.patch.25b426f68167@nixpkgs.nixlore.dev>
References: <44739@nixpkgs.nixlore.dev> <44739.patch.25b426f68167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44739#discussion_r208688240
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -33,6 +33,8 @@ stdenv.mkDerivation rec {
>      installTargets="install install-tex";
>    '';
>  
> +  checkInputs = [ procps ];

Do you know what commands are needed from  procps?
