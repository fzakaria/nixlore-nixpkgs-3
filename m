From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale_infcloud: init
Date: Tue, 19 Sep 2017 08:23:40 +0000
Message-ID: <29525.rc139626022@nixpkgs.nixlore.dev>
In-Reply-To: <29525.patch.a9f8207f9f0b@nixpkgs.nixlore.dev>
References: <29525@nixpkgs.nixlore.dev> <29525.patch.a9f8207f9f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29525#discussion_r139626022
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radicale_infcloud/default.nix b/pkgs/development/python-modules/radicale_infcloud/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, buildPythonPackage }:
> +
> +buildPythonPackage rec {
> +  pname = "radicale_infcloud";
> +  name = "${pname}-${version}";
> +  version = "972757bf4c6be8b966ee063e3741ced29ba8169f";

We prefer date of commit here, since it is human readable and can be sorted by `nix-env`.
