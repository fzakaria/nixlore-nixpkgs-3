From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgconf: init at 1.5.4
Date: Tue, 20 Nov 2018 08:24:37 +0000
Message-ID: <50771.rc234905269@nixpkgs.nixlore.dev>
In-Reply-To: <50771.rc234742351@nixpkgs.nixlore.dev>
References: <50771@nixpkgs.nixlore.dev> <50771.rc234742351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50771#discussion_r234905269
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pkgconf/default.nix b/pkgs/development/tools/misc/pkgconf/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchgit, automake, autoconf, libtool }:
> +
> +stdenv.mkDerivation rec {
> +  name = "pkgconf-1.5.4";
> +
> +  src = fetchgit {
> +    url = "https://git.dereferenced.org/pkgconf/pkgconf.git";

Where did you find the link?
