From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firestarter: init at 1.7.3
Date: Thu, 08 Aug 2019 01:10:37 +0000
Message-ID: <66294.rc311821034@nixpkgs.nixlore.dev>
In-Reply-To: <66294.rc311762141@nixpkgs.nixlore.dev>
References: <66294@nixpkgs.nixlore.dev> <66294.rc311762141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66294#discussion_r311821034
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/firestarter/default.nix b/pkgs/applications/misc/firestarter/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchFromGitHub, python3, cudatoolkit,
> +  withCuda ? true
> +}:
> +
> +with stdenv.lib;
> +stdenv.mkDerivation rec {
> +  name = "firestarter-${version}";

de9f0e03ec9
