From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: 0.4.1 -> 0.4.3, new features and plugin
Date: Sun, 10 Mar 2019 20:49:20 +0000
Message-ID: <57291.rc264057842@nixpkgs.nixlore.dev>
In-Reply-To: <57291.patch.053d79dbf08c@nixpkgs.nixlore.dev>
References: <57291@nixpkgs.nixlore.dev> <57291.patch.053d79dbf08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57291#discussion_r264057842
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/cb/default.nix b/pkgs/applications/misc/zathura/cb/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ meson ninja pkgconfig gettext ];
> +  buildInputs = [ libarchive zathura_core girara ];
> +
> +  PKG_CONFIG_ZATHURA_PLUGINDIR = "lib/zathura";
> +
> +  meta = with lib; {
> +    homepage = https://pwmt.org/projects/zathura-ps/;
> +    description = "A zathura PS plugin";

Were these two lines cloned from PS plugin and not updated after copying?
