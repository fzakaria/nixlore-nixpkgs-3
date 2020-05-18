From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: clean-ups & build docs
Date: Mon, 18 May 2020 08:41:43 +0000
Message-ID: <87904.rc426461665@nixpkgs.nixlore.dev>
In-Reply-To: <87904.patch.c9857dee7db3@nixpkgs.nixlore.dev>
References: <87904@nixpkgs.nixlore.dev> <87904.patch.c9857dee7db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87904#discussion_r426461665
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -59,19 +59,22 @@ stdenv.mkDerivation rec {
> [...]
> +    flex
> +    bison
>      gtk-doc
>      docbook-xsl-nons
> -    docbook_xml_dtd_43
> +    docbook_xml_dtd_43 # FIXME: remove in next release
>      docbook_xml_dtd_45
> +    python3

Ah. It's in both. That would be fine I suppose.
