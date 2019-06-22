From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elixir_1_9: init at 1.9.0
Date: Sat, 22 Jun 2019 18:29:39 +0000
Message-ID: <63606.rc296453462@nixpkgs.nixlore.dev>
In-Reply-To: <63606.patch.14fa74401171@nixpkgs.nixlore.dev>
References: <63606@nixpkgs.nixlore.dev> <63606.patch.14fa74401171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63606#discussion_r296453462
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
> @@ -43,27 +43,27 @@ let
> [...]
> -        elixir_1_5 = lib.callElixir ../interpreters/elixir/1.5.nix {
> +        elixir_1_6 = lib.callElixir ../interpreters/elixir/1.6.nix {
>            inherit rebar erlang;
>            debugInfo = true;
>          };
>  
> -        elixir_1_4 = lib.callElixir ../interpreters/elixir/1.4.nix {
> +        elixir_1_5 = lib.callElixir ../interpreters/elixir/1.5.nix {

This diff looks strange, did you remove 1.4? If so also delete `1.4.nix`.
