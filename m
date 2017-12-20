From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 18:02:27 +0000
Message-ID: <32866.rc158094425@nixpkgs.nixlore.dev>
In-Reply-To: <32866.rc158021676@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.rc158021676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r158094425
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  name = "orca-${version}";
> +  format = "other";
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/orca/${majorVersion}/${name}.tar.xz";
> +    sha256 = "0xk5k9cbswymma60nrfj00dl97wypx59c107fb1hwi75gm0i07a7";
> +  };
> +
> +  # doCheck = true;

Done
