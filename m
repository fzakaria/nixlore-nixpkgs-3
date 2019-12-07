From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gnome extension workspace-grid is now workspace-matrix
Date: Sat, 07 Dec 2019 00:14:09 +0000
Message-ID: <75123.rc355080109@nixpkgs.nixlore.dev>
In-Reply-To: <75123.patch.1e97dbb40528@nixpkgs.nixlore.dev>
References: <75123@nixpkgs.nixlore.dev> <75123.patch.1e97dbb40528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75123#discussion_r355080109
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/workspace-matrix/default.nix b/pkgs/desktops/gnome-3/extensions/workspace-matrix/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, findutils, glib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnome-shell-workspace-matrix";

https://github.com/NixOS/nixpkgs/pull/67876/files#r321016563
