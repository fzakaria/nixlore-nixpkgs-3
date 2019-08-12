From: "warmdarksea" <warmdarksea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Mon, 12 Aug 2019 20:42:16 +0000
Message-ID: <66534.rc313118946@nixpkgs.nixlore.dev>
In-Reply-To: <66534.rc313112216@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev> <66534.rc313112216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#discussion_r313118946
X-GitHub-Login: warmdarksea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rivalcfg/default.nix b/pkgs/misc/rivalcfg/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl, python3Packages }:
> +
> +with python3Packages; buildPythonPackage rec {

Yes, in tools/text/invoice2data. I grepped for buildPythonPackage since I was getting an error and copied from that package. Should I be using python37Packages?
