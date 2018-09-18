From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] link-grammar: init at 5.5.0
Date: Tue, 18 Sep 2018 21:00:33 +0000
Message-ID: <46863.rc218593299@nixpkgs.nixlore.dev>
In-Reply-To: <46863.patch.62c4a16ff1e2@nixpkgs.nixlore.dev>
References: <46863@nixpkgs.nixlore.dev> <46863.patch.62c4a16ff1e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46863#discussion_r218593299
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/link-grammar/default.nix b/pkgs/tools/text/link-grammar/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchurl, pkgconfig, python3, sqlite, libedit, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  version = "5.5.0";

5.5.1 is available
