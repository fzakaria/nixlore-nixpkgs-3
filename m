From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pidgin-discord: init at 0.9.2018.04.10.git.9a97886
Date: Tue, 10 Apr 2018 12:52:41 +0000
Message-ID: <38679.rc180408175@nixpkgs.nixlore.dev>
In-Reply-To: <38679.r110819483@nixpkgs.nixlore.dev>
References: <38679@nixpkgs.nixlore.dev> <38679.r110819483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38679#discussion_r180408175
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-discord/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-discord/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, pidgin, json_glib }:
> +
> +stdenv.mkDerivation rec {
> +  name = "pidgin-discord-${version}";
> +  version = "0.9.2018.04.10.git.9a97886";

version is supposed to be `unstable-yyyy-mm-dd`: https://nixos.org/nixpkgs/manual/#sec-package-naming
