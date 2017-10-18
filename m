From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libroxml: init at 2.3.0 and osm2xmap: init at 2.0 c1f7b68
Date: Wed, 18 Oct 2017 10:28:33 +0000
Message-ID: <30068.rc145374369@nixpkgs.nixlore.dev>
In-Reply-To: <30068.rc145248762@nixpkgs.nixlore.dev>
References: <30068@nixpkgs.nixlore.dev> <30068.rc145248762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30068#discussion_r145374369
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osm2xmap/default.nix b/pkgs/applications/misc/osm2xmap/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  makeFlags = [
> +    "GIT_VERSION=$(version)"
> +    "GIT_TIMESTAMP="
> +    "SHAREDIR=$(out)/share"
> +    "INSTALL_BINDIR=$(out)/bin"
> +    "INSTALL_BINDIR=$(out)/share/man/man1"
> +    "INSTALL_SHAREDIR=$(out)/share"

Typo: I wrote `INSTALL_BINDIR=$(out)/share/man/man1` instead of `INSTALL_MANDIR=$(out)/share/man/man1`
