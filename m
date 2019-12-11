From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 15:52:28 +0000
Message-ID: <75494.rc356678287@nixpkgs.nixlore.dev>
In-Reply-To: <75494.rc356605386@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.rc356605386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356678287
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pop-gtk-theme";
> +  version = "3.1.2";
> +
> +  src = fetchurl {
> +    url    = "https://github.com/pop-os/gtk-theme/archive/${version}.tar.gz";

I didn't knew file could changes, I switched to `fetchFromGitHub`, thanks !
