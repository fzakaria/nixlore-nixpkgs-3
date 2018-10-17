From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Wed, 17 Oct 2018 23:53:28 +0000
Message-ID: <48637.rc226131003@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226131003
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/apps/elementary-calendar/default.nix b/pkgs/desktops/elementary/apps/elementary-calendar/default.nix
> @@ -0,0 +1,66 @@
> +{ stdenv, fetchFromGitHub, elementary, pkgconfig, meson
> +, ninja, vala, desktop-file-utils, gtk3, granite, libgee, geoclue2
> +, intltool, libchamplain, clutter, folks, geocode-glib, python3

`intltool` not used.
