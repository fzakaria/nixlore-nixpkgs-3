From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init subdl package
Date: Fri, 29 Dec 2017 03:48:34 +0000
Message-ID: <33088.rc159022988@nixpkgs.nixlore.dev>
In-Reply-To: <33088.patch.4b481684b18c@nixpkgs.nixlore.dev>
References: <33088@nixpkgs.nixlore.dev> <33088.patch.4b481684b18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33088#discussion_r159022988
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/subdl/default.nix b/pkgs/applications/video/subdl/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, python3 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "subdl";

It depends on reviewer, but some would only accept unversioned package with a date suffix in `name`, e.g. `subdl-2017-12-30`.
