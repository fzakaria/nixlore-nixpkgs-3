From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update ycmd for go 1.11
Date: Mon, 24 Sep 2018 00:52:15 +0000
Message-ID: <47254.rc219718302@nixpkgs.nixlore.dev>
In-Reply-To: <47254.rc219715850@nixpkgs.nixlore.dev>
References: <47254@nixpkgs.nixlore.dev> <47254.rc219715850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47254#discussion_r219718302
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godef/default.nix b/pkgs/development/tools/godef/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoPackage rec {
>    name = "godef-${version}";
> -  version = "20170920-${stdenv.lib.strings.substring 0 7 rev}";
> -  rev = "b692db1de5229d4248e23c41736b431eb665615d";
> +  version = "20180911-${stdenv.lib.strings.substring 0 7 rev}";

Yeah, I figured I should update that to match contemporary practices. I'll do that when I'm back home.
