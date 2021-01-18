From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allure: init at 2.7.0
Date: Mon, 18 Jan 2021 13:25:39 +0000
Message-ID: <47376.rc559564846@nixpkgs.nixlore.dev>
In-Reply-To: <47376.patch.b1c11ef11d90@nixpkgs.nixlore.dev>
References: <47376@nixpkgs.nixlore.dev> <47376.patch.b1c11ef11d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47376#discussion_r559564846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/allure/default.nix b/pkgs/development/tools/allure/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +#url = https://dl.bintray.com/qameta/generic/io/qameta/allure/allure/2.7.0/allure-2.7.0.tgz;
> +{ lib, stdenv, makeWrapper, fetchurl, jre }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2.7.0";
> +  pname = "allure";
> +  name = "${pname}-${version}";
> +  share-app-dir = name;

What is this?
