From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svgbob: init at 2018-10-05
Date: Wed, 12 Jun 2019 11:14:18 +0000
Message-ID: <63008.rc292859828@nixpkgs.nixlore.dev>
In-Reply-To: <63008.patch.7f645e6f1c37@nixpkgs.nixlore.dev>
References: <63008@nixpkgs.nixlore.dev> <63008.patch.7f645e6f1c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63008#discussion_r292859828
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/svgbob/default.nix b/pkgs/tools/graphics/svgbob/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  sourceRoot = "source/svgbob_cli";
> +
> +  cargoSha256 = "0mnq1s809f394x83gjv9zljr07c94k48zkrwxs6ibi19shgmrnnd";
> +
> +  # Test tries to build outdated examples
> +  doCheck = false;
> +
> +  meta = with lib; {

`platforms`?
