From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cool-retro-term: fix on darwin
Date: Wed, 12 Dec 2018 16:33:18 +0000
Message-ID: <51830.rc241088633@nixpkgs.nixlore.dev>
In-Reply-To: <51830.rc241079487@nixpkgs.nixlore.dev>
References: <51830@nixpkgs.nixlore.dev> <51830.rc241079487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51830#discussion_r241088633
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qmltermwidget/default.nix b/pkgs/development/libraries/qmltermwidget/default.nix
> @@ -7,8 +7,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      repo = "qmltermwidget";
>      owner = "Swordfish90";
> -    rev = "v${version}";
> -    sha256 = "0ca500mzcqglkj0i6km0z512y3a025dbm24605xyv18l6y0l2ny3";
> +    rev = "48274c75660e28d44af7c195e79accdf1bd44963";

thx, done
