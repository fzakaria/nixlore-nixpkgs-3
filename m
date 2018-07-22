From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.labltk: init at 8.06
Date: Sun, 22 Jul 2018 14:14:16 +0000
Message-ID: <43963.rc204241713@nixpkgs.nixlore.dev>
In-Reply-To: <43963.patch.6a45638291d8@nixpkgs.nixlore.dev>
References: <43963@nixpkgs.nixlore.dev> <43963.patch.6a45638291d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43963#discussion_r204241713
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/labltk/default.nix b/pkgs/development/ocaml-modules/labltk/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  createFindlibDestdir = true;
> +
> +  postInstall = ''
> +    mkdir -p $OCAMLFIND_DESTDIR/stublibs
> +    mv $OCAMLFIND_DESTDIR/labltk/dlllabltk.so $OCAMLFIND_DESTDIR/stublibs/
> +  '';
> +
> +  meta = {

Mind adding yourself as a maintainer=?
