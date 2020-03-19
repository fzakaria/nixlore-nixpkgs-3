From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onesixtyone: init at unstable-2019-12-26
Date: Thu, 19 Mar 2020 19:24:07 +0000
Message-ID: <78609.rc395266426@nixpkgs.nixlore.dev>
In-Reply-To: <78609.patch.da971031ea15@nixpkgs.nixlore.dev>
References: <78609@nixpkgs.nixlore.dev> <78609.patch.da971031ea15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78609#discussion_r395266426
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onesixtyone/default.nix b/pkgs/tools/security/onesixtyone/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "onesixtyone";
> +  version = "0.3.3";
> +  src = fetchFromGitHub {

It's customary to have a newline between the `version` and `src` attributes.
