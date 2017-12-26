From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protocol: init at 20171226
Date: Tue, 26 Dec 2017 09:08:22 +0000
Message-ID: <33065.rc158684042@nixpkgs.nixlore.dev>
In-Reply-To: <33065.rc158683428@nixpkgs.nixlore.dev>
References: <33065@nixpkgs.nixlore.dev> <33065.rc158683428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33065#discussion_r158684042
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protocol/default.nix b/pkgs/development/python-modules/protocol/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub }:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

I removed the line and force pushed
