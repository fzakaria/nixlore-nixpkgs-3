From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nahid-fonts:init at v0.3.0
Date: Sat, 30 Mar 2019 01:15:54 +0000
Message-ID: <58488.rc270607450@nixpkgs.nixlore.dev>
In-Reply-To: <58488.patch.fd67395f4de0@nixpkgs.nixlore.dev>
References: <58488@nixpkgs.nixlore.dev> <58488.patch.fd67395f4de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58488#discussion_r270607450
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nahid-fonts/default.nix b/pkgs/data/fonts/nahid-fonts/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "nahid-fonts";
> +  version = "0.3.0";

Use `pname` instead of `name`.
