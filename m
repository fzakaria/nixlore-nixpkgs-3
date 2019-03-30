From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sahel-fonts: init at v1.0.0-alpha22
Date: Sat, 30 Mar 2019 01:13:18 +0000
Message-ID: <58480.rc270607330@nixpkgs.nixlore.dev>
In-Reply-To: <58480.patch.076ed508afe1@nixpkgs.nixlore.dev>
References: <58480@nixpkgs.nixlore.dev> <58480.patch.076ed508afe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58480#discussion_r270607330
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/sahel-fonts/default.nix b/pkgs/data/fonts/sahel-fonts/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "sahel-fonts";

The `name` attribute usually includes the version also. Use `pname` here instead of `name`.
