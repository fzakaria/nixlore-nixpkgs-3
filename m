From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.checkseum: init at 0.0.3
Date: Wed, 14 Nov 2018 19:06:51 +0000
Message-ID: <49733.rc233580151@nixpkgs.nixlore.dev>
In-Reply-To: <49733.patch.8767fd3fda91@nixpkgs.nixlore.dev>
References: <49733@nixpkgs.nixlore.dev> <49733.patch.8767fd3fda91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49733#discussion_r233580151
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/optint/default.nix b/pkgs/development/ocaml-modules/optint/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/mirage/optint/releases/download/v0.0.2/optint-v0.0.2.tbz";
> +    sha256 = "1lmb7nycmkr05y93slqi98i1lcs1w4kcngjzjwz7i230qqjpw9w1";
> +  };
> +
> +  buildInputs = [ ocaml findlib dune ];
> +
> +  buildPhase = "dune build";

here too.
