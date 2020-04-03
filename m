From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Fri, 03 Apr 2020 14:09:23 +0000
Message-ID: <84004.rc403032285@nixpkgs.nixlore.dev>
In-Reply-To: <84004.rc402643653@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.rc402643653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r403032285
X-GitHub-Login: bqv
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

Yes, oops!
