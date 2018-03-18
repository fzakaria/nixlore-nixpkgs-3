From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.timepp: init at 2018.03.17
Date: Sun, 18 Mar 2018 09:26:20 +0000
Message-ID: <37306.rc175282457@nixpkgs.nixlore.dev>
In-Reply-To: <37306.patch.66d2ec52e734@nixpkgs.nixlore.dev>
References: <37306@nixpkgs.nixlore.dev> <37306.patch.66d2ec52e734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37306#discussion_r175282457
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/timepp/default.nix b/pkgs/desktops/gnome-3/extensions/timepp/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "gnome-shell-extension-timepp-${version}";
> +  version = "440cf85dc68d9e6ba876793f13910ee6239622cf";

please you the date of the commit instead of a commit hash as version number. Dates are more human-readable.
