From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocplib-json-typed: init at 0.4
Date: Fri, 23 Sep 2016 19:01:57 +0000
Message-ID: <18779.rc80306666@nixpkgs.nixlore.dev>
In-Reply-To: <18779.patch.64b86a8b3579@nixpkgs.nixlore.dev>
References: <18779@nixpkgs.nixlore.dev> <18779.patch.64b86a8b3579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18779#discussion_r80306666
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocplib-json-typed/default.nix b/pkgs/development/ocaml-modules/ocplib-json-typed/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = [ ocaml findlib ocplib-endian uri];
> +
> +  createFindlibDestdir = true;
> +
> +  meta = {
> +    description = "Libraries for reliable manipulation JSON objects";
> +    homepage = https://github.com/OCamlPro/ocplib-json-typed;
> +    license = stdenv.lib.licenses.lgpl21;

It looks like the licence is lgpl3
