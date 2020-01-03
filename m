From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Telega voip support
Date: Fri, 03 Jan 2020 17:55:39 +0000
Message-ID: <76779.rc362901838@nixpkgs.nixlore.dev>
In-Reply-To: <76779.rc362900646@nixpkgs.nixlore.dev>
References: <76779@nixpkgs.nixlore.dev> <76779.rc362900646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76779#discussion_r362901838
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/telega/libtgvoip.nix b/pkgs/applications/editors/emacs-modes/telega/libtgvoip.nix
> @@ -0,0 +1,34 @@
> [...]
> +, alsaLib
> +, pkgconfig
> +, writeText
> +, llvmPackages
> +, libtool
> +, writeShellScriptBin
> +}:
> +clangStdenv.mkDerivation {

> Could we not put this in `emacs-modes`? It looks generally useful for non-emacs packages.

Oof, really not familliar with packaging emacs stuff. You want me to put it inside melpa overrides?
