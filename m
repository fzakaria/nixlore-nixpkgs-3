From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 11:45:09 +0000
Message-ID: <32866.rc158002223@nixpkgs.nixlore.dev>
In-Reply-To: <32866.rc157928207@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.rc157928207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r158002223
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  };
> +
> +  # doCheck = true;
> +
> +  nativeBuildInputs = [ autoreconfHook wrapGAppsHook pkgconfig libxmlxx3
> +    intltool yelp-tools itstool ];
> +
> +  buildInputs = [ python pygobject3 gtk3 pyatspi dbus-python xkbcomp

As it builds and runs fine, do you still want me to use the `propagetedBuldInputs`?
