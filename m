From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: introduce "no X" variation
Date: Wed, 20 Sep 2017 19:40:54 +0000
Message-ID: <29603.rc140071935@nixpkgs.nixlore.dev>
In-Reply-To: <29603.rc140070542@nixpkgs.nixlore.dev>
References: <29603@nixpkgs.nixlore.dev> <29603.rc140070542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29603#discussion_r140071935
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6291,10 +6291,10 @@ with pkgs;
>      lfe lfe_1_2
>      erlangR16 erlangR16_odbc
>      erlang_basho_R16B02 erlang_basho_R16B02_odbc
> -    erlangR17 erlangR17_odbc erlangR17_javac erlangR17_odbc_javac
> -    erlangR18 erlangR18_odbc erlangR18_javac erlangR18_odbc_javac
> -    erlangR19 erlangR19_odbc erlangR19_javac erlangR19_odbc_javac
> -    erlangR20 erlangR20_odbc erlangR20_javac erlangR20_odbc_javac;
> +    erlangR17 erlangR17_odbc erlangR17_javac erlangR17_odbc_javac erlangR17_nox

Indeed, but I made a pr to remove them a while back https://github.com/NixOS/nixpkgs/commit/0fafa0d7d7c89dfb8c3c7fbc5977cfe7959ebb78 (https://github.com/NixOS/nixpkgs/pull/26797)
