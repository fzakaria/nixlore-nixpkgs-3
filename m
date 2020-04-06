From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.ocaml=5Fgettext:_0.3.8_=E2=86=92_?= =?utf-8?q?0.4.1?=
Date: Mon, 06 Apr 2020 17:07:22 +0000
Message-ID: <84457.rc404251510@nixpkgs.nixlore.dev>
In-Reply-To: <84457.rc404248586@nixpkgs.nixlore.dev>
References: <84457@nixpkgs.nixlore.dev> <84457.rc404248586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84457#discussion_r404251510
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-gettext/default.nix b/pkgs/development/ocaml-modules/ocaml-gettext/default.nix
> @@ -1,38 +1,28 @@
> [...]
> +  checkInputs = lib.optional doCheck ounit;
>  
>    dontStrip = true;
>  
> -  meta = with stdenv.lib; {
> +  meta = with lib; {
>      description = "OCaml Bindings to gettext";
> -    homepage = https://forge.ocamlcore.org/projects/ocaml-gettext;

If you go there: http://forge.ocamlcore.org/projects/ocaml-gettext (no HTTPS), you can read: “Project has moved to Github: https://github.com/gildor478/ocaml-gettext”
