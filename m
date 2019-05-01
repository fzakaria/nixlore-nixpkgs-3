From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pplatex- tex error pretty printer
Date: Wed, 01 May 2019 21:34:19 +0000
Message-ID: <60666.rc280224833@nixpkgs.nixlore.dev>
In-Reply-To: <60666.patch.53a6cabf33dd@nixpkgs.nixlore.dev>
References: <60666@nixpkgs.nixlore.dev> <60666.patch.53a6cabf33dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60666#discussion_r280224833
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    meta = {
> +    description = "TeX/LaTeX family error parser";
> +    longDescription = ''
> +      pplatex is a program that displays errors from TeX/LaTeX family programs in a user friendly format.
> +    '';
> +    homepage = https://github.com/stefanhepp/pplatex;
> +    license = stdenv.lib.licenses.gpl3Plus;
> +    maintainers = [ stdenv.lib.maintainers.srgom ];

I think you would need to add an entry into `maintainers/maintainers-list.nix` to put yourself as a maintainer
