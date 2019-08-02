From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lambdasoup: init at 0.6.3
Date: Fri, 02 Aug 2019 06:32:10 +0000
Message-ID: <65516.rc309997707@nixpkgs.nixlore.dev>
In-Reply-To: <65516.rc309353014@nixpkgs.nixlore.dev>
References: <65516@nixpkgs.nixlore.dev> <65516.rc309353014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65516#discussion_r309997707
X-GitHub-Login: vbgl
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

Done. Thanks.
