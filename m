From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qscintilla: 2.9.4 -> 2.11.2 and sqlitebrowser: 3.11.2
Date: Fri, 17 May 2019 17:29:17 +0000
Message-ID: <56034.rc285218711@nixpkgs.nixlore.dev>
In-Reply-To: <56034.patch.76ad2796be28@nixpkgs.nixlore.dev>
References: <56034@nixpkgs.nixlore.dev> <56034.patch.76ad2796be28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56034#discussion_r285218711
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
> @@ -3,28 +3,29 @@
> [...]
> +  version = "2.11.1";
>  
>    name = "${pname}-${if withQt5 then "qt5" else "qt4"}-${version}";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/pyqt/QScintilla2/QScintilla-${version}/QScintilla_gpl-${version}.zip";
> -    sha256 = "04678skipydx68zf52vznsfmll2v9aahr66g50lcqbr6xsmgr1yi";
> +    url = "https://www.riverbankcomputing.com/static/Downloads/QScintilla/QScintilla_gpl-${version}.tar.gz";

Already moved to
`https://www.riverbankcomputing.com/static/Downloads/QScintilla/2.11.1/QScintilla_gpl-2.11.1.tar.gz`
