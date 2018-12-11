From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cool-retro-term: fix on darwin
Date: Tue, 11 Dec 2018 17:41:25 +0000
Message-ID: <51830.rc240719348@nixpkgs.nixlore.dev>
In-Reply-To: <51830.patch.7875e817cf9a@nixpkgs.nixlore.dev>
References: <51830@nixpkgs.nixlore.dev> <51830.patch.7875e817cf9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51830#discussion_r240719348
X-GitHub-Login: c0bw3b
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

Was #51572 not enough to fix Darwin build of `qmltermwidget` ?
