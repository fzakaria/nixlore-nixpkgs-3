From: "jeroendehaas" <jeroendehaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: init at 5.2.1
Date: Mon, 15 Oct 2018 13:33:57 +0000
Message-ID: <48428.rc225166466@nixpkgs.nixlore.dev>
In-Reply-To: <48428.rc225056335@nixpkgs.nixlore.dev>
References: <48428@nixpkgs.nixlore.dev> <48428.rc225056335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48428#discussion_r225166466
X-GitHub-Login: jeroendehaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +let
> +  version = "5.2.1";
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "fmt-${version}";
> +  src = fetchurl {

Changed.
