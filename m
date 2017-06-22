From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR20: init
Date: Thu, 22 Jun 2017 16:23:50 +0000
Message-ID: <26764.rc123558146@nixpkgs.nixlore.dev>
In-Reply-To: <26764.patch.d79b4766a5b1@nixpkgs.nixlore.dev>
References: <26764@nixpkgs.nixlore.dev> <26764.patch.d79b4766a5b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26764#discussion_r123558146
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5984,7 +5984,8 @@ with pkgs;
>      erlang_basho_R16B02 erlang_basho_R16B02_odbc
>      erlangR17 erlangR17_odbc erlangR17_javac erlangR17_odbc_javac
>      erlangR18 erlangR18_odbc erlangR18_javac erlangR18_odbc_javac
> -    erlangR19 erlangR19_odbc erlangR19_javac erlangR19_odbc_javac;
> +    erlangR19 erlangR19_odbc erlangR19_javac erlangR19_odbc_javac
> +    erlangR20 erlangR20_odbc erlangR20_javac erlangR20_odbc_javac;

I think we shouldn't make the list even bigger, just expose R20 here. Other variants are available in `beam.interpreters` now.
