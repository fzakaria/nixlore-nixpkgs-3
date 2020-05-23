From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comedilib: init at 0.11.0
Date: Sat, 23 May 2020 22:54:42 +0000
Message-ID: <84243.rc429584319@nixpkgs.nixlore.dev>
In-Reply-To: <84243.rc429583361@nixpkgs.nixlore.dev>
References: <84243@nixpkgs.nixlore.dev> <84243.rc429583361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84243#discussion_r429584319
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/comedilib/default.nix b/pkgs/development/libraries/comedilib/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, docbook_xsl
> +, docbook_xml_dtd_44
> +, swig
> +, perl
> +, python3
> +# Can be used to create pdf documentation, but it makes the build
> +# fail and it's not worth the closure size increase
> +# , dblatex

:1234: .
