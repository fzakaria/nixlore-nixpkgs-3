From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifelines: init at unstable-2019-05-07
Date: Sat, 18 May 2019 19:53:23 +0000
Message-ID: <26537.rc285354135@nixpkgs.nixlore.dev>
In-Reply-To: <26537.patch.8f60b7c905c2@nixpkgs.nixlore.dev>
References: <26537@nixpkgs.nixlore.dev> <26537.patch.8f60b7c905c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26537#discussion_r285354135
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lifelines/default.nix b/pkgs/applications/misc/lifelines/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, gettext, libiconv, bison, ncurses, perl, autoreconfHook }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "lifelines";
> +  version = "unstable-2019-05-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "MarcNo";

Redirects to a dedicated repo -> https://github.com/lifelines/lifelines
