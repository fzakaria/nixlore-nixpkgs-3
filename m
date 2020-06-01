From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: init he and escape-string-regexp
Date: Mon, 01 Jun 2020 09:40:40 +0000
Message-ID: <86773.rc433137652@nixpkgs.nixlore.dev>
In-Reply-To: <86773.rc432962618@nixpkgs.nixlore.dev>
References: <86773@nixpkgs.nixlore.dev> <86773.rc432962618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86773#discussion_r433137652
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -63212,6 +63230,24 @@ in
> [...]
> +    src = fetchurl {
> +      url = "https://registry.npmjs.org/he/-/he-1.2.0.tgz";
> +      sha512 = "F/1DnUGPopORZi0ni+CvrCgHQ5FyEAHRLSApuYWMmrbSwoN2Mn/7k+Gl38gJnR7yyDZk6WLXwiGod1JOWNDKGw==";
> +    };
> +    buildInputs = globalBuildInputs;
> +    meta = {
> +      description = "A robust HTML entities encoder/decoder with full Unicode support.";
> +      homepage = https://mths.be/he;

done, thanks
