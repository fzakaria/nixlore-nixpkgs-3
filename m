From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pick-colour-picker: init at unstable-2019-10-11
Date: Sat, 14 Dec 2019 19:48:06 +0000
Message-ID: <74562.rc357934914@nixpkgs.nixlore.dev>
In-Reply-To: <74562.rc357862386@nixpkgs.nixlore.dev>
References: <74562@nixpkgs.nixlore.dev> <74562.rc357862386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74562#discussion_r357934914
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pick-colour-picker/default.nix b/pkgs/development/python-modules/pick-colour-picker/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    glib
> +    pygobject3
> +    pycairo
> +    gtk3
> +    gobject-introspection

See https://github.com/NixOS/nixpkgs/issues/56943
