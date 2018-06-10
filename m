From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Sun, 10 Jun 2018 09:21:20 +0000
Message-ID: <41723.rc194250978@nixpkgs.nixlore.dev>
In-Reply-To: <41723.patch.6d4069964f6c@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev> <41723.patch.6d4069964f6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#discussion_r194250978
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbytesize/default.nix b/pkgs/development/libraries/libbytesize/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "libbytesize";
> +    rev = version;
> +    sha256 = "1ys5d8rya8x4q34gn1hr96z7797s9gdzah0y0d7g84x5x6k50p30";
> +  };
> +
> +  outputs = [ "out" "dev" "devdoc" ];
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig gettext gtk-doc libxslt docbook_xsl python3 ];

See above, add `docbook_xml_dtd_43`.
