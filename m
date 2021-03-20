From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdmapsharing: init at 3.9.10
Date: Sat, 20 Mar 2021 04:52:45 +0000
Message-ID: <81619.rc598063049@nixpkgs.nixlore.dev>
In-Reply-To: <81619.patch.179b0d9ddc51@nixpkgs.nixlore.dev>
References: <81619@nixpkgs.nixlore.dev> <81619.patch.179b0d9ddc51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81619#discussion_r598063049
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdmapsharing/default.nix b/pkgs/development/libraries/libdmapsharing/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    which
> +    pkg-config
> +    python3
> +    gobject-introspection
> +    vala
> +    gtk-doc
> +    docbook-xsl-nons
> +    docbook_xml_dtd_43

it would be nice if this list is ordered alphabetically, althrough it is not a requirement.
