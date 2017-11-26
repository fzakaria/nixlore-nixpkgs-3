From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamqpcpp: init at 2.7.4
Date: Sun, 26 Nov 2017 12:25:51 +0000
Message-ID: <32073.rc153068469@nixpkgs.nixlore.dev>
In-Reply-To: <32073.patch.3aecf955484e@nixpkgs.nixlore.dev>
References: <32073@nixpkgs.nixlore.dev> <32073.patch.3aecf955484e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32073#discussion_r153068469
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libamqpcpp/default.nix b/pkgs/development/libraries/libamqpcpp/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +    name = "libamqpcpp-2.7.4";

We use a 2 space indentation.
