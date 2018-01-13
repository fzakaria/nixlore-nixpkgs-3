From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flootty: init at 3.2.1
Date: Sat, 13 Jan 2018 12:19:27 +0000
Message-ID: <33793.rc161371072@nixpkgs.nixlore.dev>
In-Reply-To: <33793.patch.d40d41ef51cb@nixpkgs.nixlore.dev>
References: <33793@nixpkgs.nixlore.dev> <33793.patch.d40d41ef51cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33793#discussion_r161371072
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flootty/default.nix b/pkgs/development/python-modules/flootty/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {

`buildPythonApplication` looks more appropriate to me.
