From: "magnusjonsson" <magnusjonsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opti: init at 1.0.3
Date: Sun, 02 Dec 2018 02:29:11 +0000
Message-ID: <51033.rc238082808@nixpkgs.nixlore.dev>
In-Reply-To: <51033.rc237977262@nixpkgs.nixlore.dev>
References: <51033@nixpkgs.nixlore.dev> <51033.rc237977262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51033#discussion_r238082808
X-GitHub-Login: magnusjonsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opti/default.nix b/pkgs/development/ocaml-modules/opti/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  version = "1.0.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/magnusjonsson/opti/releases/download/${version}/opti-${version}.tbz";
> +    sha256 = "ed9ba56dc06e9d2b1bf097964cc65ea37db787d4f239c13d0dd74693f5b50a1e";
> +  };
> +
> +  meta = {

Nitpick obliged :)
