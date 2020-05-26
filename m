From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql_ppx: init at 0.7.1
Date: Tue, 26 May 2020 13:54:37 +0000
Message-ID: <88931.rc430430368@nixpkgs.nixlore.dev>
In-Reply-To: <88931.patch.0d3019fb3b38@nixpkgs.nixlore.dev>
References: <88931@nixpkgs.nixlore.dev> <88931.patch.0d3019fb3b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88931#discussion_r430430368
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/graphql_ppx/default.nix b/pkgs/development/ocaml-modules/graphql_ppx/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = {
> +    homepage = "https://github.com/reasonml-community/graphql_ppx";
> +    description = "GraphQL PPX rewriter for Bucklescript/ReasonML";
> +    license = lib.licenses.bsd3;
> +    maintainers = [ lib.maintainers.jtcoolen ];

You can also add me to the maintainers.
