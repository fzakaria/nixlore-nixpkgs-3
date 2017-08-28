From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libipfix: init at 110209
Date: Mon, 28 Aug 2017 20:06:35 +0000
Message-ID: <28638.rc135620234@nixpkgs.nixlore.dev>
In-Reply-To: <28638.patch.87bce0423cfc@nixpkgs.nixlore.dev>
References: <28638@nixpkgs.nixlore.dev> <28638.patch.87bce0423cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28638#discussion_r135620234
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libipfix/default.nix b/pkgs/development/libraries/libipfix/default.nix
> @@ -0,0 +1,16 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation {
> +  name = "libipfix";

The name attribute is missing the version number: `name = "libipfix-${version}";`
