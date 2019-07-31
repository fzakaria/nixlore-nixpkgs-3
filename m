From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lambdasoup: init at 0.6.3
Date: Wed, 31 Jul 2019 17:53:19 +0000
Message-ID: <65516.rc309353014@nixpkgs.nixlore.dev>
In-Reply-To: <65516.patch.bd9a7131a15e@nixpkgs.nixlore.dev>
References: <65516@nixpkgs.nixlore.dev> <65516.patch.bd9a7131a15e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65516#discussion_r309353014
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lambdasoup/default.nix b/pkgs/development/ocaml-modules/lambdasoup/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ markup ];
> +
> +  meta = {
> +    description = "Functional HTML scraping and rewriting with CSS in OCaml";
> +    homepage = "https://aantron.github.io/lambdasoup/";
> +    license = lib.licenses.mit;

This version is in fact licensed under bsd. Let's fix this up and perhaps leave a comment near the version to remember to switch to MIT?
