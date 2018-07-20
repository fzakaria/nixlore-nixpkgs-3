From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci: init at 0.0.4705-deba4df
Date: Fri, 20 Jul 2018 02:54:01 +0000
Message-ID: <43608.rc203926585@nixpkgs.nixlore.dev>
In-Reply-To: <43608.rc203840617@nixpkgs.nixlore.dev>
References: <43608@nixpkgs.nixlore.dev> <43608.rc203840617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43608#discussion_r203926585
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/circleci/default.nix b/pkgs/applications/misc/circleci/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl, bash }:
> +
> +stdenv.mkDerivation rec {
> +  name = "circleci-${version}";
> +  version = "0.0.4705-deba4df";
> +
> +  src = fetchurl {

Thanks for your suggestions!
