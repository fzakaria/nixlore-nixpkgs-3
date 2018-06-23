From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sat, 23 Jun 2018 13:58:42 +0000
Message-ID: <42122.rc197612779@nixpkgs.nixlore.dev>
In-Reply-To: <42122.patch.49008f9c71ac@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev> <42122.patch.49008f9c71ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#discussion_r197612779
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-reader/default.nix b/pkgs/development/guile-modules/guile-reader/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://download.savannah.nongnu.org/releases/guile-reader/${name}.tar.gz";
> +    sha256 = "0592s2s8ampqmqwilc4fvcild6rb9gy79di6vxv5kcdmv23abkgx";
> +  };
> +
> +  patches = [(
> +     fetchurl {

This formatting might be a little more regular (2 space indentation and parentheses):

https://github.com/NixOS/nixpkgs/blob/19ef534fbb044f2b95e0043c6e0f8b582d94952b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix#L54-L59
