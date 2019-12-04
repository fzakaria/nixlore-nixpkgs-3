From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] restya-board: 0.6 -> 0.6.7
Date: Wed, 04 Dec 2019 19:24:34 +0000
Message-ID: <74888.rc353936534@nixpkgs.nixlore.dev>
In-Reply-To: <74888.patch.1788aebccca0@nixpkgs.nixlore.dev>
References: <74888@nixpkgs.nixlore.dev> <74888.patch.1788aebccca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74888#discussion_r353936534
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/restya-board/default.nix b/pkgs/servers/web-apps/restya-board/default.nix
> @@ -1,41 +1,45 @@
> [...]
>  
>  let
>  
> -  hide-card-id = fetchurl {
> -    url = "https://github.com/RestyaPlatform/board-apps/releases/download/v2/r_hide_card_id-v0.1.2.zip";
> -    sha256 = "1scm696rs8wx0z2y0g6r9vf01b0yay79azw8n785c6zdvrbqw7dp";
> +  hide-card-additional-information = fetchurl {
> +    url = "https://github.com/RestyaPlatform/board-apps/releases/download/v1/r_hide_card_additional_informations-v0.1.3.zip";

use `fetchFromGitHub` here also
