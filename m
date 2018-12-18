From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add sepaxml & fints
Date: Tue, 18 Dec 2018 14:19:37 +0000
Message-ID: <52486.rc242553788@nixpkgs.nixlore.dev>
In-Reply-To: <52486.r186089197@nixpkgs.nixlore.dev>
References: <52486@nixpkgs.nixlore.dev> <52486.r186089197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52486#discussion_r242553788
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sepaxml/default.nix b/pkgs/development/python-modules/sepaxml/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # Tests require extra dependencies
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/raphaelm/python-sepaxml/;
> +    description = "SEPA Direct Debit XML generation in python";
> +    license = licenses.mit;

`maintainers` is missing
