From: "jtcoolen" <jtcoolen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql_ppx: init at 0.7.1
Date: Tue, 26 May 2020 14:06:46 +0000
Message-ID: <88931.rc430439426@nixpkgs.nixlore.dev>
In-Reply-To: <88931.rc430430368@nixpkgs.nixlore.dev>
References: <88931@nixpkgs.nixlore.dev> <88931.rc430430368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88931#discussion_r430439426
X-GitHub-Login: jtcoolen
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

Done!
