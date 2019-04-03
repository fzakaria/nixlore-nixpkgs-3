From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacks: init at 2.3e
Date: Wed, 03 Apr 2019 11:48:53 +0000
Message-ID: <58538.rc271702153@nixpkgs.nixlore.dev>
In-Reply-To: <58538.rc270419271@nixpkgs.nixlore.dev>
References: <58538@nixpkgs.nixlore.dev> <58538.rc270419271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58538#discussion_r271702153
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/stacks/default.nix b/pkgs/applications/science/biology/stacks/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl, zlib }:
> +    
> +stdenv.mkDerivation rec {
> +  name = "stacks-${version}";
> +  version = "2.2";

This is the version we have well tested. I can upgrade the package anyway...
