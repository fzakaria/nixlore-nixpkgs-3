From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sat, 23 Jun 2018 13:54:21 +0000
Message-ID: <42122.rc197612681@nixpkgs.nixlore.dev>
In-Reply-To: <42122.patch.49008f9c71ac@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev> <42122.patch.49008f9c71ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#discussion_r197612681
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-reader/default.nix b/pkgs/development/guile-modules/guile-reader/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +       The idea is to make it easy to build procedures that extend
> +       Guile’s read procedure. Readers supporting various syntax
> +       variants can easily be written, possibly by re-using existing
> +       “token readers” of a standard Scheme readers. For example, it
> +       is used to implement Skribilo’s R5RS-derived document syntax.
> +    '';
> +    homepage = "https://www.gnu.org/software/guile-ncurses/";

No need to quote the URL
