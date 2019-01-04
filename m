From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elixir_1_8: init at 1.8.0-rc.1
Date: Fri, 04 Jan 2019 14:44:12 +0000
Message-ID: <52932.rc245315970@nixpkgs.nixlore.dev>
In-Reply-To: <52932.rc245154604@nixpkgs.nixlore.dev>
References: <52932@nixpkgs.nixlore.dev> <52932.rc245154604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52932#discussion_r245315970
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7697,7 +7697,7 @@ in
>    inherit (beam.interpreters)
>      erlang erlangR18 erlangR19 erlangR20 erlangR21
>      erlang_odbc erlang_javac erlang_odbc_javac erlang_nox erlang_basho_R16B02
> -    elixir elixir_1_7 elixir_1_6 elixir_1_5 elixir_1_4 elixir_1_3
> +    elixir elixir_1_8 elixir_1_7 elixir_1_6 elixir_1_5 elixir_1_4 elixir_1_3

Given [the official documentation](https://hexdocs.pm/elixir/1.8.0-rc.1/compatibility-and-deprecations.html), Elixir 1.3 is indeed not supported anymore. I’ll push a new commit to drop support in `nixpkgs` tonight.
