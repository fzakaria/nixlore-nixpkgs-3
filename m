From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 22:58:38 +0000
Message-ID: <84004.rc402643653@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.79ccc0a546ae@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.79ccc0a546ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402643653
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ pkg-config texinfo ];
> +  buildInputs = [ guile ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Bindings to Libgcrypt for GNU Guile";
> +    homepage = "https://notabug.org/cwebber/guile-gcrypt";

Isn't this for `guile-json`?
