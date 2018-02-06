From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init subdl package
Date: Tue, 06 Feb 2018 21:16:38 +0000
Message-ID: <33088.rc166444501@nixpkgs.nixlore.dev>
In-Reply-To: <33088.rc159022988@nixpkgs.nixlore.dev>
References: <33088@nixpkgs.nixlore.dev> <33088.rc159022988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33088#discussion_r166444501
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/subdl/default.nix b/pkgs/applications/video/subdl/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, python3 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "subdl";

Indeed, please put a version or at least date at the end. Otherwise, nix-env will never be able to update it.
